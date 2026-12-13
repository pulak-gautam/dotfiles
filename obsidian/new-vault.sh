#!/bin/sh
if [ -z "$1" ]; then echo "Usage: new-vault.sh <vault-name>"; exit 1; fi
dest="$HOME/Documents/$1"
mkdir -p "$dest/daily"
cp -a "$(dirname "$0")/template/." "$dest/"
if [ "$(uname)" = "Darwin" ]; then sed -i '' 's/"Alt"/"Meta"/g' "$dest/.obsidian/hotkeys.json"; fi
