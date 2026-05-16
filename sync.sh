#!/bin/bash
# Sync vault content to Quartz content/ folder, then commit and push.
# Usage: bash sync.sh "optional commit message"

VAULT="/mnt/c/Users/cheny/OneDrive - HKUST Connect/UST/UST 4.3"
DEST="$(dirname "$0")/content"

rsync -av --delete \
  --exclude="ABOUT_ME" \
  --exclude="inbox" \
  --exclude="BEFORE_SLEEP_WATCH" \
  --exclude=".obsidian" \
  --exclude=".claude" \
  --exclude="CLAUDE.md" \
  --exclude="*.canvas" \
  "$VAULT/" "$DEST/"

cd "$(dirname "$0")"
git add content/
git commit -m "${1:-sync wiki content}"
git push
