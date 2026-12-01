#!/usr/bin/env bash
# Print a SHA-256 and size for every file in a folder, formatted as a Markdown table
# ready to paste into release notes.
# Usage: bash tools/make-checksums.sh /path/to/folder
set -euo pipefail
dir="${1:-.}"
if command -v sha256sum >/dev/null 2>&1; then hash() { sha256sum "$1" | cut -d' ' -f1; }
else hash() { shasum -a 256 "$1" | cut -d' ' -f1; }; fi
echo "| File | Size | SHA-256 |"
echo "| --- | --- | --- |"
find "$dir" -maxdepth 1 -type f \( -name '*.oudep' -o -name '*.onnx' -o -name '*.gguf' -o -name '*.zip' \) | sort | while read -r f; do
  size=$(du -h "$f" | cut -f1)
  echo "| \`$(basename "$f")\` | $size | \`$(hash "$f")\` |"
done
