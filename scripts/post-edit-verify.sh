#!/bin/bash
# PostToolUse hook: basic code verification for JS/TS edits
set -euo pipefail

input=$(cat)
file_path=$(echo "$input" | jq -r '.file_path // empty')

if [ -z "$file_path" ] || [ ! -f "$file_path" ]; then
  exit 0
fi

case "$file_path" in
  *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs) ;;
  *) exit 0 ;;
 esac

output=""

# console.log / debugger scan
if command -v rg >/dev/null 2>&1; then
  logs=$(rg -n "console\\.log|debugger" "$file_path" || true)
else
  logs=$(grep -nE "console\\.log|debugger" "$file_path" || true)
fi

if [ -n "$logs" ]; then
  output+="⚠️ console.log/debugger found:\n$logs"
fi

# Prettier check (if available)
if command -v prettier >/dev/null 2>&1; then
  prettier_out=$(prettier --check "$file_path" 2>&1 || true)
  if echo "$prettier_out" | grep -qi "Code style issues"; then
    [ -n "$output" ] && output+=$'\n'
    output+="❌ Prettier check failed for $file_path"
  fi
fi

# TypeScript typecheck (if available and tsconfig exists)
# Only shows errors for the edited file, not the entire project
if command -v npx >/dev/null 2>&1; then
  dir=$(dirname "$file_path")
  tsconfig_dir=""
  while [ "$dir" != "/" ]; do
    if [ -f "$dir/tsconfig.json" ]; then
      tsconfig_dir="$dir"
      break
    fi
    dir=$(dirname "$dir")
  done

  if [ -n "$tsconfig_dir" ]; then
    # Run tsc, filter to only errors for THIS file, limit to 10 lines
    tsc_out=$(cd "$tsconfig_dir" && npx tsc --noEmit --pretty false 2>&1 || true)
    filtered=$(echo "$tsc_out" | grep -F "$file_path" | head -10)
    if [ -n "$filtered" ]; then
      [ -n "$output" ] && output+=$'\n'
      output+="❌ TypeScript errors in $file_path:\n$filtered"
    fi
  fi
fi

if [ -n "$output" ]; then
  echo -e "$output"
fi
