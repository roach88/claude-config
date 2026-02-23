#!/bin/bash
# PreToolUse hook: suggest committer for git commit commands
# Soft hook — allows the command but prints suggestion
set -euo pipefail

input=$(cat)
cmd=$(echo "$input" | jq -r '.tool_input.command // ""')

[ -z "$cmd" ] && exit 0

# Match git commit (but not git commit --amend or other subcommands)
if echo "$cmd" | grep -qE "^git\s+commit\s"; then
  echo "💡 Consider using 'committer file1 file2 -m \"message\"' for safer file validation and selective staging." >&2
fi

exit 0
