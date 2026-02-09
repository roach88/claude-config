#!/bin/bash
# PreToolUse hook: block dev server unless in tmux
set -euo pipefail

input=$(cat)
tool=$(echo "$input" | jq -r '.tool_name // .tool // ""')
cmd=$(echo "$input" | jq -r '.tool_input.command // ""')

if [ "$tool" != "Bash" ]; then
  exit 0
fi

if ! echo "$cmd" | grep -Eq "(^| )npm run dev|(^| )pnpm dev|(^| )yarn dev"; then
  exit 0
fi

if [ -z "${TMUX:-}" ]; then
  cat <<'EOF'
{
  "decision": "block",
  "reason": "⛔ Dev server should run inside tmux to preserve logs. Start tmux first: tmux new -s dev"
}
EOF
fi
