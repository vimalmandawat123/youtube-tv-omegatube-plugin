#!/usr/bin/env bash
set -euo pipefail

rm -f plugin.zip
files=(plugin.json strings.json theme.json cards.json rail.json home.json)
[[ -d images ]] && files+=(images)

zip -r plugin.zip "${files[@]}" -x "*.DS_Store" "*__MACOSX*"
echo "Created plugin.zip"
