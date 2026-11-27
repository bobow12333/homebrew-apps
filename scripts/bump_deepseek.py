#!/usr/bin/env python3
"""Update Casks/deepseek-pake.rb from the latest Pake release."""

import hashlib
import json
import os
import pathlib
import re
import shutil
import sys
import tempfile
import urllib.request

API = "https://api.github.com/repos/tw93/Pake/releases/latest"
ASSET = "DeepSeek.dmg"
CASK = pathlib.Path(__file__).resolve().parents[1] / "Casks" / "deepseek-pake.rb"
HEADERS = {
    "Accept": "application/vnd.github+json",
    "User-Agent": "homebrew-apps-autobump/1.0",
}
if token := os.environ.get("GITHUB_TOKEN"):
    HEADERS["Authorization"] = f"Bearer {token}"


def get(url, dst=None):
    req = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=120) as resp:
        if dst is None:
            return resp.read()
        with open(dst, "wb") as f:
            shutil.copyfileobj(resp, f)


def main():
    release = json.loads(get(API))
    tag = release["tag_name"]

    match = re.fullmatch(r"[Vv]?(\d+(?:\.\d+)+)", tag)
    if not match:
        sys.exit(f"unexpected tag: {tag}")
    version = match.group(1)

    asset = next((a for a in release["assets"] if a["name"] == ASSET), None)
    if asset is None:
        sys.exit(f"{ASSET} not found in release {tag}")

    url = asset["browser_download_url"]
    if not re.fullmatch(
        r"https://github\.com/tw93/Pake/releases/download/[^/]+/DeepSeek\.dmg",
        url,
    ):
        sys.exit(f"unexpected download URL: {url}")

    text = CASK.read_text()
    if f'version "{version}"' in text:
        print(f"already at {version}")
        return 0

    with tempfile.NamedTemporaryFile(suffix=".dmg") as tmp:
        get(url, tmp.name)
        digest = hashlib.sha256()
        with open(tmp.name, "rb") as f:
            for chunk in iter(lambda: f.read(1024 * 1024), b""):
                digest.update(chunk)
    sha = digest.hexdigest()

    api_digest = (asset.get("digest") or "").removeprefix("sha256:")
    if api_digest and api_digest != sha:
        sys.exit(f"digest mismatch: api={api_digest} download={sha}")

    replacements = {
        r'^  version ".*"$': f'  version "{version}"',
        r'^  sha256 ".*"$': f'  sha256 "{sha}"',
    }
    for pattern, replacement in replacements.items():
        text, count = re.subn(pattern, replacement, text, count=1, flags=re.M)
        if count != 1:
            sys.exit(f"could not update {pattern!r} in {CASK}")

    CASK.write_text(text)
    print(f"bumped to {version} ({sha})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
