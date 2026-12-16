#!/usr/bin/env bash
# Rebuild the ZIP files in dist/ that Claude app users upload, one per skill.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist
for dir in skills/*/; do
  name=$(basename "$dir")
  (cd skills && zip -qr "../dist/$name.zip" "$name")
  echo "built dist/$name.zip"
done
