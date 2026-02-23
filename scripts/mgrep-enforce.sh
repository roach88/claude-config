#!/bin/bash
# PreToolUse hook: block WebSearch, redirect to mgrep --web
set -euo pipefail
input=$(cat)
tool=$(echo "$input" | jq -r '.tool_name // .tool // ""')

if [ "$tool" = "WebSearch" ]; then
  jq -n '{decision:"block", reason:"WebSearch is blocked. Use the mgrep skill instead: mgrep --web --answer \"your query\""}'
fi
