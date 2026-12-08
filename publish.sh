#!/bin/bash
VAULT="/Users/owenthomas/Documents/The Dreaming King/The Dreaming King/"
QUARTZ="/Users/owenthomas/The-Dreaming-King"

rsync -av --delete --delete-excluded \
  --exclude '.obsidian' --exclude '.git' --exclude '.trash' --exclude '.DS_Store' \
  --exclude '/zGM Only' \
  "$VAULT" "$QUARTZ/content/"

cd "$QUARTZ" || exit 1
npx quartz sync
