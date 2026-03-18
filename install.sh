#!/bin/bash
set -e

DEST="$HOME/.claude/commands"
FILE="cleanup.md"
URL="https://raw.githubusercontent.com/katsuki916/claude-code-cleanup-skill/main/cleanup.md"

mkdir -p "$DEST"

if [ -f "$DEST/$FILE" ]; then
  echo "Updating $DEST/$FILE ..."
else
  echo "Installing $DEST/$FILE ..."
fi

curl -fsSL "$URL" -o "$DEST/$FILE"

echo "Done! Type /cleanup in Claude Code to use it."
