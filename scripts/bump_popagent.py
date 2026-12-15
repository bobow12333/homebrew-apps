#!/usr/bin/env python3
"""Update Casks/popagent.rb from PopAgent's official download redirects."""

import hashlib
import pathlib
import re
import shutil
import sys
import tempfile
import urllib.request

DOWNLOADS = {
    "arm": "https://popagent.ai/downloads/popagent.dmg",
    "intel": "https://popagent.ai/downloads/popagent-intel.dmg",
}
URL_RES = {
    "arm": re.compile(
        r"https://download\.popagent\.ai/uploads/files/(\d+)/PopAgent-(\d+(?:\.\d+)+)\.dmg"
    ),
    "intel": re.compile(
        r"https://download\.popagent\.ai/uploads/files/(\d+)/PopAgent-(\d+(?:\.\d+)+)-x86_64\.dmg"
    ),
}
URL_TEMPLATES = {
    "arm": "https://download.popagent.ai/uploads/files/{fid}/PopAgent-#{{version}}.dmg",
    "intel": "https://download.popagent.ai/uploads/files/{fid}/PopAgent-#{{version}}-x86_64.dmg",
}
CASK = pathlib.Path(__file__).resolve().parents[1] / "Casks" / "popagent.rb"
HEADERS = {"User-Agent": "homebrew-apps-autobump/1.0"}


def resolve(url):
    req = urllib.request.Request(url, headers=HEADERS, method="HEAD")
    with urllib.request.urlopen(req, timeout=120) as resp:
        return resp.geturl()


def get(url, dst):
    req = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=120) as resp:
        with open(dst, "wb") as f:
            shutil.copyfileobj(resp, f)


def sha256(path):
    digest = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def update_arch(text, arch, url, sha):
    pattern = re.compile(
        rf'(  on_{arch} do\n    sha256 ")[^"]*("\n    url ")[^"]*(")'
    )
    text, count = pattern.subn(
        lambda m: f"{m.group(1)}{sha}{m.group(2)}{url}{m.group(3)}",
        text,
        count=1,
    )
    if count != 1:
        sys.exit(f"could not update on_{arch} block in {CASK}")
    return text


def main():
    urls = {}
    templates = {}
    versions = {}
    for arch, source in DOWNLOADS.items():
        url = resolve(source)
        match = URL_RES[arch].fullmatch(url)
        if not match:
            sys.exit(f"unexpected {arch} download URL: {url}")
        fid, versions[arch] = match.groups()
        urls[arch] = url
        templates[arch] = URL_TEMPLATES[arch].format(fid=fid)

    if len(set(versions.values())) != 1:
        sys.exit(f"architecture versions differ: {versions}")
    version = versions["arm"]

    text = CASK.read_text()
    if f'version "{version}"' in text:
        print(f"already at {version}")
        return 0

    hashes = {}
    for arch, url in urls.items():
        with tempfile.NamedTemporaryFile(suffix=".dmg") as tmp:
            get(url, tmp.name)
            hashes[arch] = sha256(tmp.name)

    text, count = re.subn(
        r'^  version ".*"$', f'  version "{version}"', text, count=1, flags=re.M
    )
    if count != 1:
        sys.exit(f"could not update version in {CASK}")
    for arch in DOWNLOADS:
        text = update_arch(text, arch, templates[arch], hashes[arch])

    CASK.write_text(text)
    print(f"bumped to {version} (arm={hashes['arm']}, intel={hashes['intel']})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
