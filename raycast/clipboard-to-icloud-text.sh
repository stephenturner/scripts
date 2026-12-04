#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Clipboard to iCloud Drive
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🤖
# @raycast.packageName Academic
# @raycast.argument1 { "type": "text", "placeholder": "Title (optional)", "optional": true }

# Documentation:
# @raycast.description Save clipboard text as a dated .txt file in iCloud Drive/Apps/ElevenReader
# @raycast.author stephen_turner
# @raycast.authorURL https://raycast.com/stephen_turner

# Only works on MacOS
if [ "$(uname)" != "Darwin" ]; then
    echo "macOS only (requires pbpaste and iCloud Drive)"
    exit 1
fi

dir="$HOME/Library/Mobile Documents/com~apple~CloudDocs/Apps/ElevenReader"
mkdir -p "$dir"

# Raycast sets LC_ALL=UTF-8, which makes pbpaste transcode to Mac OS Roman
text=$(LC_ALL=en_US.UTF-8 pbpaste)
if [ -z "${text//[[:space:]]/}" ]; then
    echo "Clipboard is empty"
    exit 1
fi

# Title is the argument if given, otherwise the first non-blank line
title="$1"
if [ -z "$title" ]; then
    title=$(printf '%s\n' "$text" | grep -m1 -v '^[[:space:]]*$')
fi

# First three words of the title, lowercased and hyphenated
slug=$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/ /g' \
    | awk '{ out = $1; for (i = 2; i <= 3 && i <= NF; i++) out = out "-" $i; print out }')
[ -z "$slug" ] && slug="note"

# 2026-12-04-first-three-words.txt, with -2, -3, ... if that name is taken
base="$(date +%Y-%m-%d)-$slug"
file="$dir/$base.txt"
n=2
while [ -e "$file" ]; do
    file="$dir/$base-$n.txt"
    n=$((n + 1))
done

printf '%s\n' "$text" > "$file"
echo "Saved to iCloud Drive/Apps/ElevenReader/$(basename "$file")"
