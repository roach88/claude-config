#!/bin/bash
# PreToolUse hook: enforce /mode constraints (development/review/research)
set -euo pipefail

input=$(cat)
tool=$(echo "$input" | jq -r '.tool_name // .tool // ""')

mode_file="$HOME/.claude/contexts/active-mode"
mode="development"
if [ -f "$mode_file" ]; then
  mode=$(cat "$mode_file" | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')
fi

case "$mode" in
  review)
    if [ "$tool" = "Write" ] || [ "$tool" = "Edit" ]; then
      jq -n --arg reason "Review mode: writes are blocked. Switch with /mode development." '{decision:"block", reason:$reason}'
    fi
    ;;
  research)
    if [ "$tool" = "Write" ] || [ "$tool" = "Edit" ] || [ "$tool" = "Bash" ] || [ "$tool" = "Task" ]; then
      jq -n --arg reason "Research mode: only read/web tools allowed. Switch with /mode development." '{decision:"block", reason:$reason}'
    fi
    ;;
  *)
    # development or unknown: no-op
    ;;
esac
