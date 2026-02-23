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
    block "⛔ Credentials file edit blocked: $basename\n\nAlternatives:\n• Set values via env vars: export API_KEY=xxx\n• Use a .env file (add to .gitignore) and load with dotenv\n• Use a secrets manager (1Password CLI: op read)\n• Edit the file manually: Q can do this outside Claude Code"
    ;;
  *.pem|*.key|*.p12|*.pfx)
    block "⛔ Private key file edit blocked: $basename\n\nAlternatives:\n• Generate new keys: ssh-keygen -t ed25519 -f ~/.ssh/mykey\n• Store keys in ~/.ssh/ with 600 permissions\n• Reference keys by path in config, never inline\n• Q can edit key files manually if needed"
    ;;
esac

exit 0
