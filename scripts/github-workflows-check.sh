#!/bin/bash
# SessionStart hook: Check if GitHub workflows for Claude Code are missing
# Prompts user to run /init-github-workflows if needed

# Only check if we're in a git repo
if ! git rev-parse --git-dir > /dev/null 2>&1; then
  exit 0
fi

# Check if this repo has a GitHub remote (not just local git)
REMOTE=$(git remote get-url origin 2>/dev/null)
if [ -z "$REMOTE" ]; then
  exit 0
fi

# Only check GitHub repos
if [[ ! "$REMOTE" =~ github\.com ]]; then
  exit 0
fi

# Extract repo name for commands
REPO=$(echo "$REMOTE" | sed 's/.*github.com[:/]\(.*\)\.git/\1/')

# Check if workflows exist
CLAUDE_WORKFLOW=".github/workflows/claude.yml"
BRIDGE_WORKFLOW=".github/workflows/greptile-claude-bridge.yml"

MISSING=""
if [ ! -f "$CLAUDE_WORKFLOW" ]; then
  MISSING="$MISSING\n  - claude.yml (responds to @claude mentions)"
fi
if [ ! -f "$BRIDGE_WORKFLOW" ]; then
  MISSING="$MISSING\n  - greptile-claude-bridge.yml (Greptile → Claude automation)"
fi

if [ -n "$MISSING" ]; then
  echo -e "⚠️  GitHub Claude workflows missing:$MISSING"
  echo ""
  echo "Run /init-github-workflows to add them."
  echo ""
  echo "Then set the secret:"
  echo "  op read \"op://Personal/Anthropic/credential\" | gh secret set ANTHROPIC_API_KEY --repo $REPO"
fi
