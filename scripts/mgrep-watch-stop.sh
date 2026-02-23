#!/bin/bash
# SessionEnd hook: stop mgrep watch process
set -euo pipefail
input=$(cat)
session_id=$(echo "$input" | jq -r '.session_id // "unknown"')

pid_file="/tmp/mgrep-watch-pid-${session_id}.txt"

if [ ! -f "$pid_file" ]; then
  exit 0
fi

pid=$(cat "$pid_file")
kill "$pid" 2>/dev/null || true
rm -f "$pid_file"
