#!/bin/bash
# SessionStart hook: start mgrep watch for file indexing
set -euo pipefail
input=$(cat)
session_id=$(echo "$input" | jq -r '.session_id // "unknown"')

pid_file="/tmp/mgrep-watch-pid-${session_id}.txt"
log_file="/tmp/mgrep-watch-${session_id}.log"

if [ -f "$pid_file" ]; then
  exit 0
fi

if command -v mgrep &>/dev/null; then
  mgrep watch > "$log_file" 2>&1 &
  echo $! > "$pid_file"
fi
