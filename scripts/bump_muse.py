#!/usr/bin/env python3
"""Update Casks/muse-meta.rb from Meta's Sparkle appcast."""

import hashlib
import pathlib
import re
import shutil
import sys
import tempfile
import time
import urllib.request
import xml.etree.ElementTree as ET
from email.utils import parsedate_to_datetime

APPCAST = "https://www.facebook.com/endo/release/appcast.xml?channel=production"
CASK = pathlib.Path(__file__).resolve().parents[1] / "Casks" / "muse-meta.rb"
HEADERS = {"User-Agent": "homebrew-apps-autobump/1.0"}
SPARKLE = "{http://www.andymatuschak.org/xml-namespaces/sparkle}"
URL_RE = re.compile(
    r"https://scontent(?:-[a-z0-9-]+)?\.xx\.fbcdn\.net/"
    r"v/t39\.\d+-\d+/[^/?#\s]+\.dmg\?[^#\s]+"
)
URL_EXPIRY_RE = re.compile(r"[?&]oe=([0-9a-f]{8})(?:&|$)", re.I)
REFRESH_BEFORE = 48 * 60 * 60


def get(url, dst=None):
    req = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=120) as resp:
        if dst is None:
            return resp.read()
        with open(dst, "wb") as f:
            shutil.copyfileobj(resp, f)


def url_expiry(url):
    match = URL_EXPIRY_RE.search(url)
    return int(match.group(1), 16) if match else None


def valid_url(url):
    if not URL_RE.fullmatch(url):
        return False
    query = url.split("?", 1)[1]
    keys = {part.split("=", 1)[0] for part in query.split("&")}
    return {"oh", "oe"} <= keys and url_expiry(url) is not None


def url_path(url):
    return url.split("?", 1)[0]


def parse_appcast(payload):
    root = ET.fromstring(payload)
    best = None
    for item in root.findall("./channel/item"):
        version_el = item.find(f"{SPARKLE}shortVersionString")
        enclosure = item.find("enclosure")
        if version_el is None or enclosure is None:
            continue
        version = (version_el.text or "").strip()
        url = enclosure.get("url", "")
        if not re.fullmatch(r"\d+(?:\.\d+)+", version):
            sys.exit(f"unexpected version: {version!r}")
        if not valid_url(url):
            sys.exit(f"unexpected download URL: {url}")
        try:
            stamp = parsedate_to_datetime(item.findtext("pubDate") or "")
        except (TypeError, ValueError):
            stamp = None
        if best is None or (stamp is not None and (best[0] is None or stamp > best[0])):
            best = (stamp, version, url)
    if best is None:
        sys.exit("no usable item in appcast")
    return best[1], best[2]


def cask_field(text, field):
    match = re.search(rf'^  {field} "(.*)"$', text, flags=re.M)
    if not match:
        sys.exit(f"could not find {field} in {CASK}")
    return match.group(1)


def replace_field(text, field, value):
    pattern = rf'^  {field} ".*"$'
    text, count = re.subn(
        pattern, lambda _: f'  {field} "{value}"', text, count=1, flags=re.M
    )
    if count != 1:
        sys.exit(f"could not update {field} in {CASK}")
    return text


def sha256_of(url):
    digest = hashlib.sha256()
    with tempfile.NamedTemporaryFile(suffix=".dmg") as tmp:
        get(url, tmp.name)
        with open(tmp.name, "rb") as f:
            for chunk in iter(lambda: f.read(1024 * 1024), b""):
                digest.update(chunk)
    return digest.hexdigest()


def main():
    version, url = parse_appcast(get(APPCAST))
    text = CASK.read_text()
    current_version = cask_field(text, "version")
    current_sha = cask_field(text, "sha256")
    current_url = cask_field(text, "url")

    if current_version != version:
        sha = sha256_of(url)
        text = replace_field(text, "version", version)
        text = replace_field(text, "sha256", sha)
        text = replace_field(text, "url", url)
        CASK.write_text(text)
        print(f"bumped to {version} ({sha})")
        return 0

    if url_path(url) != url_path(current_url):
        sha = sha256_of(url)
        text = replace_field(text, "sha256", sha)
        text = replace_field(text, "url", url)
        CASK.write_text(text)
        print(f"updated artifact for {version} ({sha})")
        return 0

    expiry = url_expiry(current_url)
    if expiry is None or expiry - time.time() < REFRESH_BEFORE:
        if current_url == url:
            sys.exit(f"download URL for {version} is about to expire and appcast returned no new URL")
        text = replace_field(text, "url", url)
        CASK.write_text(text)
        print(f"refreshed download URL for {version}")
        return 0

    print(f"already at {version}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
