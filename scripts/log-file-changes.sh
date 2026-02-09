#!/bin/bash
# PostToolUse hook: log file changes for downstream hooks
# Populates ~/.claude/file-changes/ so console-log-final-check and session-end-eval work
set -euo pipefail

input=$(cat)
session_id=$(echo "$input" | jq -r '.session_id // "unknown"')
tool=$(echo "$input" | jq -r '.tool_name // .tool // "unknown"')
file_path=$(echo "$input" | jq -r '.tool_input.file_path // empty')

# Nothing to log without a file path
[ -z "$file_path" ] && exit 0

log_dir="$HOME/.claude/file-changes"
mkdir -p "$log_dir"

log_file="$log_dir/$(date +%Y-%m-%d).log"
timestamp=$(date '+%H:%M:%S')

# Format: timestamp | session_id | tool_name | file_path
printf '%s | %s | %s | %s\n' "$timestamp" "$session_id" "$tool" "$file_path" >> "$log_file"

exit 0
