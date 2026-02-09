#!/bin/bash
# Pre-PR hook: Ensure code-reviewer-jiro has reviewed the changes
# Blocks PR creation if no recent review exists

set -euo pipefail

# Get current date in MM-DD-YY format
TODAY=$(date '+%m-%d-%y')

# Check if docs/code-reviews/ exists and has a review from today
REVIEW_DIR="docs/code-reviews"

if [ ! -d "$REVIEW_DIR" ]; then
    echo '{"status": "blocked", "message": "⛔ NO CODE REVIEW FOUND\n\nYou must run code-reviewer-jiro before creating a PR.\n\nSpawn the agent to review your changes first:\n  Task tool → subagent_type: code-reviewer-jiro\n\nReview documents go in docs/code-reviews/"}'
    exit 0
fi

# Look for any review from today
TODAYS_REVIEWS=$(find "$REVIEW_DIR" -name "*${TODAY}.md" -type f 2>/dev/null | head -1)

if [ -z "$TODAYS_REVIEWS" ]; then
    # Check for any recent reviews (last 3 days)
    RECENT_REVIEWS=$(find "$REVIEW_DIR" -name "*.md" -type f -mtime -3 2>/dev/null | head -3)

    if [ -z "$RECENT_REVIEWS" ]; then
        echo '{"status": "blocked", "message": "⛔ NO RECENT CODE REVIEW\n\nNo code reviews found in the last 3 days.\n\nYou must run code-reviewer-jiro before creating a PR.\n\nSpawn the agent to review your changes."}'
    else
        echo '{"status": "warn", "message": "⚠️ NO CODE REVIEW TODAY\n\nFound older reviews but none from today:\n'"$(echo "$RECENT_REVIEWS" | sed 's/^/  /')"'\n\nConsider running code-reviewer-jiro for current changes before creating PR."}'
    fi
    exit 0
fi

# Found today's review - check verdict
VERDICT=$(grep -m1 "^## Verdict:" "$TODAYS_REVIEWS" 2>/dev/null | sed 's/^## Verdict: //' || echo "Unknown")

if echo "$VERDICT" | grep -qi "Unacceptable\|Requires Refinement"; then
    echo '{"status": "blocked", "message": "⛔ CODE REVIEW REQUIRES FIXES\n\nTodays review verdict: '"$VERDICT"'\n\nReview: '"$TODAYS_REVIEWS"'\n\nAddress all required fixes before creating PR."}'
    exit 0
fi

# All good
echo '{"status": "ok", "message": "✓ Code review passed ('"$VERDICT"')"}'
