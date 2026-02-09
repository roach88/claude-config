#!/bin/bash
# PostToolUse hook: prompt Greptile review after PR creation
# Advisory only (PostToolUse cannot block)
set -euo pipefail

INPUT=$(cat)

# Extract PR URL from tool output
PR_URL=$(echo "$INPUT" | jq -r '.tool_response // .tool_output // empty' 2>/dev/null | grep -oE 'https://github.com/[^/]+/[^/]+/pull/[0-9]+' | head -1)

if [ -z "$PR_URL" ]; then
  PR_URL=$(echo "$INPUT" | grep -oE 'https://github.com/[^/]+/[^/]+/pull/[0-9]+' | head -1)
fi

[ -z "$PR_URL" ] && exit 0

PR_NUMBER=$(echo "$PR_URL" | grep -oE '[0-9]+$')
[ -z "$PR_NUMBER" ] && exit 0

cat <<EOF
NEXT STEP: /await-greptile ${PR_NUMBER}

PR #${PR_NUMBER} created. Run the command above to start autonomous Greptile review.
EOF

exit 0
