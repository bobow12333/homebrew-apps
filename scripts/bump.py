#!/usr/bin/env python3
"""Update Casks/ima-copilot.rb from Tencent's public download config."""

import hashlib
import json
import pathlib
import re
import shutil
import sys
import tempfile
import urllib.request

API = (
    "https://ima.qq.com/cgi-bin/fe_config_proxy/get_rainbow_config"
    "?group=ima-download-config&key=download-config"
)
CASK = pathlib.Path(__file__).resolve().parents[1] / "Casks" / "ima-copilot.rb"
HEADERS = {
    "User-Agent": "homebrew-ima-autobump/1.0",
    "Accept": "application/json",
}
URL_RE = re.compile(
    r"https://app-dl\.ima\.qq\.com/mac_channel/ima\.copilot_universal_[^/]+\.dmg"
)


def get(url, dst=None):
    req = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=120) as resp:
        if dst is None:
            return resp.read()
        with open(dst, "wb") as f:
            shutil.copyfileobj(resp, f)


def main():
    payload = json.loads(get(API))
    value = payload["value"]
    cfg = json.loads(value) if isinstance(value, str) else value

    url = cfg["official"]["mac"]["url"]
    if not URL_RE.fullmatch(url):
        sys.exit(f"unexpected download URL: {url}")

    match = re.search(r"_(\d+(?:\.\d+)+)_(\d+)\.dmg$", url)
    if not match:
        sys.exit(f"cannot parse version from: {url}")
    version = f"{match.group(1)},{match.group(2)}"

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

    replacements = {
        r'^  version ".*"$': f'  version "{version}"',
        r'^  sha256 ".*"$': f'  sha256 "{digest.hexdigest()}"',
        r'^  url ".*"$': f'  url "{url}"',
    }
    for pattern, replacement in replacements.items():
        text, count = re.subn(pattern, replacement, text, count=1, flags=re.M)
        if count != 1:
            sys.exit(f"could not update {pattern!r} in {CASK}")

    CASK.write_text(text)
    print(f"bumped to {version} ({digest.hexdigest()})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
