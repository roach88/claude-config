#!/bin/bash
# SessionEnd hook: log session file changes
# Stripped to just the useful part — no placeholder summaries
set -euo pipefail

input=$(cat)
cwd=$(echo "$input" | jq -r '.cwd // empty')
session_id=$(echo "$input" | jq -r '.session_id // empty')

[ -z "$cwd" ] && exit 0

project=$(basename "${cwd:-.}")
log_file="$HOME/.claude/file-changes/$(date +%Y-%m-%d).log"

changed_files=""
if [ -f "$log_file" ] && [ -n "$session_id" ]; then
  changed_files=$(grep " $session_id " "$log_file" 2>/dev/null | awk -F'|' '{print $4}' | sed 's/^ *//;s/ *$//' | sort -u || true)
fi

# Only write eval if there were actual changes
[ -z "$changed_files" ] && exit 0

mkdir -p "$HOME/.claude/session-evals"
eval_file="$HOME/.claude/session-evals/eval-$(date +%Y%m%d-%H%M%S).md"

{
  echo "# $project — $(date '+%Y-%m-%d %H:%M')"
  echo ""
  echo "Session: $session_id"
  echo ""
  echo "## Files Changed"
  echo "$changed_files" | sed 's/^/- /'
} > "$eval_file"

exit 0
