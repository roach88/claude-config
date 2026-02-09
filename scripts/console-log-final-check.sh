#!/bin/bash
# Stop hook: final scan for console.log/debugger in modified files
set -euo pipefail

input=$(cat)
session_id=$(echo "$input" | jq -r '.session_id // ""')

log_file="$HOME/.claude/file-changes/$(date +%Y-%m-%d).log"
if [ ! -f "$log_file" ]; then
  exit 0
fi

files=$(grep " $session_id " "$log_file" 2>/dev/null | awk -F'|' '{print $4}' | sed 's/^ *//;s/ *$//' | sort -u || true)
[ -z "$files" ] && exit 0

found=""
for f in $files; do
  [ -f "$f" ] || continue
  case "$f" in
    *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs) ;;
    *) continue ;;
  esac
  if command -v rg >/dev/null 2>&1; then
    hit=$(rg -n "console\\.log|debugger" "$f" || true)
  else
    hit=$(grep -nE "console\\.log|debugger" "$f" || true)
  fi
  if [ -n "$hit" ]; then
    found+=$'\n'
    found+="$f:\n$hit"
  fi
  done

if [ -n "$found" ]; then
  echo "⚠️ Final debug scan detected console.log/debugger in modified files:" >&2
  echo -e "$found" >&2
  echo "" >&2
  echo "Remove all console.log/debugger statements before finishing." >&2
  exit 2
fi

exit 0
