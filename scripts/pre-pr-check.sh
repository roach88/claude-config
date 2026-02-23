#!/bin/bash
# PreToolUse hook: configurable pre-PR gates
# Reads project config from .claude/pre-pr.json, falls back to sensible defaults.
#
# Config format (.claude/pre-pr.json):
# {
#   "review": {
#     "paths": ["docs/reviews/*/jiro-*.md"],
#     "maxAgeDays": 3,
#     "blockVerdicts": ["Unacceptable", "Requires Refinement"]
#   },
#   "tests": { "command": "pytest -x" },
#   "lint": { "command": "npm run lint" },
#   "custom": [
#     { "name": "secrets scan", "command": "git secrets --scan" }
#   ]
# }
set -euo pipefail

block() {
  jq -n --arg reason "$1" '{decision:"block", reason:$reason}'
  exit 0
}

git_root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
config_file="$git_root/.claude/pre-pr.json"

# Load config or use defaults
if [ -f "$config_file" ]; then
  config=$(cat "$config_file")
else
  config='{
    "review": {
      "paths": ["docs/reviews/*/*.md"],
      "maxAgeDays": 3,
      "blockVerdicts": ["Unacceptable", "Requires Refinement"]
    }
  }'
fi

# ─── Review Gate ───────────────────────────────────────────────

review=$(echo "$config" | jq -r '.review // empty')

if [ -n "$review" ]; then
  max_age=$(echo "$config" | jq -r '.review.maxAgeDays // 3')
  paths=$(echo "$config" | jq -r '.review.paths // ["docs/reviews/*/*.md"] | .[]')

  # Find review files matching any configured path pattern
  found_reviews=""
  while IFS= read -r pattern; do
    [ -z "$pattern" ] && continue
    # Expand glob from git root
    matches=$(find "$git_root" -path "$git_root/$pattern" -type f 2>/dev/null || true)
    [ -n "$matches" ] && found_reviews+="$matches"$'\n'
  done <<< "$paths"
  found_reviews=$(echo "$found_reviews" | grep -v '^$' | sort -u || true)

  if [ -z "$found_reviews" ]; then
    block "⛔ NO CODE REVIEW FOUND\n\nYou must run code-reviewer-jiro before creating a PR.\nSpawn: Task tool → subagent_type: code-reviewer-jiro"
  fi

  # Filter to recent reviews (within maxAgeDays)
  recent_reviews=""
  while IFS= read -r review_file; do
    [ -z "$review_file" ] && continue
    if find "$review_file" -mtime -"$max_age" -print -quit 2>/dev/null | grep -q .; then
      recent_reviews+="$review_file"$'\n'
    fi
  done <<< "$found_reviews"
  recent_reviews=$(echo "$recent_reviews" | grep -v '^$' || true)

  if [ -z "$recent_reviews" ]; then
    block "⛔ NO RECENT CODE REVIEW\n\nNo reviews found within the last ${max_age} days.\nRun code-reviewer-jiro before creating a PR."
  fi

  # Check verdicts in the most recent review
  latest_review=$(echo "$recent_reviews" | head -1)
  verdict=$(grep -m1 -E "^(## Verdict|>\s*Verdict)" "$latest_review" 2>/dev/null \
    | sed 's/^## Verdict:\s*//; s/^>\s*Verdict:\s*//' || echo "Unknown")

  # Check against blockVerdicts
  block_verdicts=$(echo "$config" | jq -r '.review.blockVerdicts // ["Unacceptable", "Requires Refinement"] | .[]')
  while IFS= read -r bv; do
    [ -z "$bv" ] && continue
    if echo "$verdict" | grep -qi "$bv"; then
      rel_path="${latest_review#$git_root/}"
      block "⛔ CODE REVIEW: ${verdict}\n\nReview: ${rel_path}\n\nTo fix:\n1. Read the review file above for specific issues\n2. Fix each item the reviewer flagged\n3. Re-run: Task tool → subagent_type: code-reviewer-jiro\n4. Retry gh pr create after a passing review"
    fi
  done <<< "$block_verdicts"
fi

# ─── Tests Gate ────────────────────────────────────────────────

test_cmd=$(echo "$config" | jq -r '.tests.command // empty')

if [ -n "$test_cmd" ]; then
  if ! (cd "$git_root" && eval "$test_cmd" > /dev/null 2>&1); then
    block "⛔ TESTS FAILED\n\nCommand: ${test_cmd}\n\nTo fix:\n1. Run the command manually to see failures: ${test_cmd}\n2. Fix failing tests or the code they test\n3. Verify all pass before retrying gh pr create"
  fi
fi

# ─── Lint Gate ─────────────────────────────────────────────────

lint_cmd=$(echo "$config" | jq -r '.lint.command // empty')

if [ -n "$lint_cmd" ]; then
  if ! (cd "$git_root" && eval "$lint_cmd" > /dev/null 2>&1); then
    block "⛔ LINT FAILED\n\nCommand: ${lint_cmd}\n\nTo fix:\n1. Try auto-fix: ${lint_cmd} --fix (if supported)\n2. Or run manually to see issues: ${lint_cmd}\n3. Fix remaining issues and retry gh pr create"
  fi
fi

# ─── Custom Gates ──────────────────────────────────────────────

custom_count=$(echo "$config" | jq -r '.custom | length // 0' 2>/dev/null || echo 0)

if [ "$custom_count" -gt 0 ]; then
  for i in $(seq 0 $((custom_count - 1))); do
    name=$(echo "$config" | jq -r ".custom[$i].name // \"custom check $i\"")
    cmd=$(echo "$config" | jq -r ".custom[$i].command // empty")
    [ -z "$cmd" ] && continue

    if ! (cd "$git_root" && eval "$cmd" > /dev/null 2>&1); then
      block "⛔ ${name} FAILED\n\nCommand: ${cmd}\n\nTo fix:\n1. Run the command manually to see output: ${cmd}\n2. Address the issues it reports\n3. Retry gh pr create after it passes"
    fi
  done
fi

# All gates passed
exit 0
