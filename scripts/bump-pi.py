#!/usr/bin/env python3
"""Bump Formula/pi.rb to the latest earendil-works/pi GitHub release.

Only the version line changes: checksums are verified ad-hoc at install time
against upstream's SHA256SUMS, so they are not pinned in the formula.
Exits 0 and changes nothing when the tap is already on the latest release.
"""
import json
import re
import sys
import urllib.request

REPO = "earendil-works/pi"
FORMULA = "Formula/pi.rb"


def fetch(url: str) -> bytes:
    with urllib.request.urlopen(url, timeout=60) as resp:
        return resp.read()


def main() -> int:
    formula = open(FORMULA).read()
    current = re.search(r'version "([^"]+)"', formula).group(1)

    release = json.loads(fetch(f"https://api.github.com/repos/{REPO}/releases/latest"))
    tag = release["tag_name"]  # e.g. v1.12.0
    latest = tag.lstrip("v")
    if latest == current:
        print(f"already up to date ({tag})")
        return 0

    out = formula.replace(f'version "{current}"', f'version "{latest}"', 1)
    open(FORMULA, "w").write(out)
    print(f"bumped {current} -> {latest}")
    return 0


if __name__ == "__main__":
    sys.exit(main())