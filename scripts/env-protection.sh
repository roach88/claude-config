#!/bin/bash
# PreToolUse hook: block edits to .env files and files containing secrets
# Prevents accidental exposure of API keys, tokens, and credentials
set -euo pipefail

input=$(cat)
file_path=$(echo "$input" | jq -r '.tool_input.file_path // empty')

[ -z "$file_path" ] && exit 0

block() {
  local reason="$1"
  jq -n --arg reason "$reason" '{decision:"block", reason:$reason}'
  exit 0
}

basename=$(basename "$file_path")

# Allow .env.example, .env.sample, .env.template (these are safe — no real secrets)
case "$basename" in
  .env.example|.env.sample|.env.template|.env.defaults)
    exit 0
    ;;
esac

# Block known credential files
case "$basename" in
  credentials.json|credentials.yml|service-account*.json)
    block "⛔ Credentials file edit blocked: $basename\n\nEdit credential files manually to avoid accidental exposure."
    ;;
  *.pem|*.key|*.p12|*.pfx)
    block "⛔ Private key file edit blocked: $basename\n\nNever edit private keys programmatically."
    ;;
esac

exit 0
