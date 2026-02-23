#!/bin/bash
# SessionEnd hook: warn about orphaned cc-* tmux sessions
set -euo pipefail

# Check for tmux
command -v tmux >/dev/null 2>&1 || exit 0

# Find cc-* sessions
sessions=$(tmux list-sessions -F '#{session_name}' 2>/dev/null | grep '^cc-' || true)

if [ -n "$sessions" ]; then
  count=$(echo "$sessions" | wc -l | tr -d ' ')
  echo "⚠️  ${count} orphaned tmux subagent session(s) still running:" >&2
  echo "$sessions" | sed 's/^/  - /' >&2
  echo "Kill with: tmux kill-session -t <name>" >&2
fi

exit 0
