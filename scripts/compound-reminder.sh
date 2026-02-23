#!/bin/bash
# Stop hook: remind to compound learnings when work was done in a project
#
# Checks if the current project has docs/solutions/ (uses compound system)
# and if work was done (git changes or recent commits). If so, suggests
# running /workflows:compound to document any non-trivial problems solved.
set -euo pipefail

# Only applies in git repos
git_root=$(git rev-parse --show-toplevel 2>/dev/null || true)
if [ -z "$git_root" ]; then
  exit 0
fi

# Only applies if project uses the compound system
if [ ! -d "$git_root/docs/solutions" ]; then
  exit 0
fi

# Check for work done: uncommitted changes or recent commits (last 3 hours)
changes=$(git -C "$git_root" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
recent_commits=$(git -C "$git_root" log --oneline --since="3 hours ago" 2>/dev/null | wc -l | tr -d ' ')

if [ "$changes" -gt 0 ] || [ "$recent_commits" -gt 0 ]; then
  echo "💡 If you solved a non-trivial problem this session, run /workflows:compound to document it."
fi

exit 0
