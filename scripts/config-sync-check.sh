#!/bin/bash
# SessionStart hook: check if live ~/.claude/ and repo ~/Dev/tools/claude-config/ are in sync
set -euo pipefail

repo="$HOME/Dev/tools/claude-config"
live="$HOME/.claude"

[ ! -d "$repo" ] && exit 0

# Quick check: compare CLAUDE.md timestamps
if [ -f "$repo/CLAUDE.md" ] && [ -f "$live/CLAUDE.md" ]; then
  repo_hash=$(md5 -q "$repo/CLAUDE.md" 2>/dev/null || echo "a")
  live_hash=$(md5 -q "$live/CLAUDE.md" 2>/dev/null || echo "b")
  if [ "$repo_hash" != "$live_hash" ]; then
    echo "⚠️  ~/.claude/CLAUDE.md and ~/Dev/tools/claude-config/CLAUDE.md are out of sync." >&2
    echo "   Run install.sh or manually sync." >&2
  fi
fi

exit 0
