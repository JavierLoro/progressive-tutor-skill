#!/usr/bin/env bash
# Packages every skill under skills/ into dist/<name>.skill
# A .skill file is a zip whose root is a single <name>/ directory.
set -euo pipefail

command -v zip >/dev/null || { echo "zip not found — on Windows use ./build.ps1" >&2; exit 1; }

cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist

for dir in skills/*/; do
  name="$(basename "$dir")"
  (cd skills && zip -qr "../dist/$name.skill" "$name")
  echo "built dist/$name.skill"
done
