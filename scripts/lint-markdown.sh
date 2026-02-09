#!/bin/bash
# PostToolUse hook: Lint markdown files with vale and markdownlint

set -euo pipefail

# Read tool input from stdin
input=$(cat)
file_path=$(echo "$input" | jq -r '.file_path // empty')

# Only process markdown files
if [[ "$file_path" != *.md ]]; then
    exit 0
fi

# Check file exists
if [[ ! -f "$file_path" ]]; then
    exit 0
fi

output=""

# Run markdownlint if available
if command -v markdownlint &>/dev/null; then
    mdlint=$(markdownlint "$file_path" 2>&1 | head -5 || true)
    if [[ -n "$mdlint" ]]; then
        output+="$mdlint"
    fi
fi

# Run vale if available
if command -v vale &>/dev/null; then
    valout=$(vale --output=line "$file_path" 2>/dev/null | head -5 || true)
    if [[ -n "$valout" ]]; then
        [[ -n "$output" ]] && output+=$'\n'
        output+="$valout"
    fi
fi

# Output results if any
if [[ -n "$output" ]]; then
    echo "$output"
fi
