#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

mkdir -p "$CLAUDE_DIR"

# Symlink individual config items (won't clobber machine-local state)
items=(CLAUDE.md AGENTS.md rules scripts agents skills growth-journal.md)

for item in "${items[@]}"; do
  src="$REPO_DIR/$item"
  dest="$CLAUDE_DIR/$item"

  if [ ! -e "$src" ]; then
    echo "skip: $item (not in repo)"
    continue
  fi

  if [ -L "$dest" ]; then
    echo "update: $item (re-linking)"
    rm "$dest"
  elif [ -e "$dest" ]; then
    echo "backup: $item -> $item.bak"
    mv "$dest" "$dest.bak"
  fi

  ln -s "$src" "$dest"
  echo "linked: $item"
done

# Settings needs special handling — merge hooks into existing settings
# rather than overwriting (machine may have local plugin/permission config)
if [ -f "$CLAUDE_DIR/settings.json" ]; then
  echo ""
  echo "NOTE: settings.json NOT auto-linked (would overwrite local config)."
  echo "To use repo settings: cp $REPO_DIR/settings.json $CLAUDE_DIR/settings.json"
  echo "Or manually merge hooks/permissions from the repo copy."
else
  ln -s "$REPO_DIR/settings.json" "$CLAUDE_DIR/settings.json"
  echo "linked: settings.json (no existing config found)"
fi

echo ""
echo "Done. Restart Claude Code to pick up changes."
