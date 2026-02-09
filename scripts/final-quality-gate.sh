#!/bin/bash
# Stop hook: final quality gate for modified files
# Blocks session completion if high-severity issues found
# Only flags issues in NEWLY ADDED/CHANGED lines (via git diff), not pre-existing code
set -euo pipefail

input=$(cat)
session_id=$(echo "$input" | jq -r '.session_id // ""')
cwd=$(echo "$input" | jq -r '.cwd // empty')

[ -z "$cwd" ] && exit 0
cd "$cwd" 2>/dev/null || exit 0

# Get the diff of added lines only (+ lines from git diff)
# This ensures we only flag issues the agent introduced, not pre-existing code
diff_output=$(git diff HEAD --unified=0 2>/dev/null || git diff --unified=0 2>/dev/null || echo "")
[ -z "$diff_output" ] && exit 0

found=""
flag() {
  local label="$1" file="$2" detail="$3"
  found+=$'\n'"── $label in $file:"$'\n'"$detail"
}

# Parse diff: extract added lines per file with line numbers
current_file=""
while IFS= read -r line; do
  # Track which file we're in
  if echo "$line" | grep -q '^+++ b/'; then
    current_file=$(echo "$line" | sed 's|^+++ b/||')
    continue
  fi

  # Only look at added lines (start with +, not +++)
  if ! echo "$line" | grep -q '^+[^+]'; then
    continue
  fi

  added="${line#+}"

  # Determine file type and run checks
  case "$current_file" in
    *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs)
      echo "$added" | grep -qE "console\\.log|\\bdebugger\\b" && \
        flag "console.log/debugger" "$current_file" "  $added"
      echo "$added" | grep -qE "@ts-ignore\s*$" && \
        flag "@ts-ignore without comment" "$current_file" "  $added"
      echo "$added" | grep -qE "@ts-expect-error\s*$" && \
        flag "@ts-expect-error without comment" "$current_file" "  $added"
      echo "$added" | grep -qE "catch\s*\([^)]*\)\s*\{\s*\}" && \
        flag "empty catch block" "$current_file" "  $added"
      ;;
    *.py)
      echo "$added" | grep -qE "^\s*except:\s*$" && \
        flag "bare except" "$current_file" "  $added"
      echo "$added" | grep -qE "breakpoint\(\)" && \
        flag "breakpoint()" "$current_file" "  $added"
      echo "$added" | grep -qE "pdb\\.set_trace" && \
        flag "pdb.set_trace" "$current_file" "  $added"
      ;;
  esac

  # Test file checks
  case "$current_file" in
    *.test.*|*.spec.*|*_test.*|*_spec.*|*/test_*|*/__tests__/*)
      echo "$added" | grep -qE "\\.(only|skip)\s*\(" && \
        flag ".only/.skip (skips other tests)" "$current_file" "  $added"
      ;;
  esac

  # Hardcoded secrets (any code file)
  case "$current_file" in
    *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs|*.py)
      echo "$added" | grep -qE "(api_key|apikey|secret|token|password)\s*[:=]\s*['\"][^'\"]{8,}" && \
        flag "possible hardcoded secret" "$current_file" "  $added"
      ;;
  esac

done <<< "$diff_output"

if [ -n "$found" ]; then
  cat >&2 <<EOF
⛔ Final quality gate found issues in newly added code:
$found

Fix all issues above before finishing.
  - console.log/debugger: remove or replace with proper logging
  - .only/.skip: remove so full test suite runs
  - @ts-ignore without comment: add explanation or fix the type error
  - empty catch: handle the error or add a comment explaining why it's safe
  - hardcoded secrets: move to environment variables
  - breakpoint/pdb: remove debug statements
EOF
  exit 2
fi

exit 0
