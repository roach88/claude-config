#!/bin/bash
# PreToolUse hook: block destructive commands
# First hook in PreToolUse chain — fail fast before anything else
set -euo pipefail

input=$(cat)
cmd=$(echo "$input" | jq -r '.tool_input.command // ""')

[ -z "$cmd" ] && exit 0

block() {
  local reason="$1"
  jq -n --arg reason "$reason" '{decision:"block", reason:$reason}'
  exit 0
}

# rm -rf (allow build artifacts, caches, dotdirs in projects; block system-level destruction)
if echo "$cmd" | grep -qE "rm\s+(-[a-zA-Z]*f[a-zA-Z]*\s+|.*--force)" ; then
  # Allow: /tmp, build artifacts, node_modules, caches, project dotdirs
  safe="false"
  # Known safe directory names (anywhere in path)
  echo "$cmd" | grep -qE "rm\s.*(/(tmp|build|dist|\.next|node_modules|__pycache__|\.cache|\.turbo|\.atomic|\.nx|\.parcel-cache|\.tsbuildinfo|coverage|\.nyc_output|\.pytest_cache|\.mypy_cache|\.ruff_cache|\.venv|venv|env)(/|$|\s))" && safe="true"
  # Any dotdir inside a project (not system-level like /., /etc, /usr, /var, ~/)
  echo "$cmd" | grep -qE "rm\s.*\./\." && safe="true"
  # Relative paths to build/cache dirs
  echo "$cmd" | grep -qE "rm\s+(-[a-zA-Z]*f[a-zA-Z]*\s+)?\./?(build|dist|out|coverage|\.next)" && safe="true"

  if [ "$safe" = "false" ]; then
    # Check if targeting system-critical paths
    if echo "$cmd" | grep -qE "rm\s.*(^/[^U]|/usr|/etc|/var|/System|/Library|\s~/?$|\s~/\.)"; then
      block "⛔ Destructive rm on system path blocked: $cmd\n\nThis targets a system-critical location. Ask Q for explicit permission."
    fi
    # Catch broad rm -rf on non-obvious targets
    block "⛔ Destructive rm blocked: $cmd\n\nUse 'trash file1 file2' for recoverable deletion via macOS Trash.\nIf this is a project build/cache directory, add it to the whitelist in destructive-command-guard.sh.\n\nAsk Q for explicit permission to proceed."
  fi
fi

# git force operations
if echo "$cmd" | grep -qE "git\s+(push\s+.*(-f|--force)|reset\s+--hard|clean\s+-(f|fd|fdx))"; then
  block "⛔ Destructive git operation blocked: $cmd\n\nThis can permanently destroy work. Ask Q for explicit permission."
fi

# git rebase (can rewrite history)
if echo "$cmd" | grep -qE "git\s+rebase\s+" && ! echo "$cmd" | grep -qE "git\s+rebase\s+--abort"; then
  block "⛔ Git rebase blocked: $cmd\n\nRebasing rewrites commit history. Ask Q for explicit permission."
fi

# Database destruction
if echo "$cmd" | grep -qiE "(DROP\s+(TABLE|DATABASE|SCHEMA|INDEX)|TRUNCATE\s+TABLE|DELETE\s+FROM\s+\S+\s*$|DELETE\s+FROM\s+\S+\s*;)"; then
  block "⛔ Destructive database operation blocked: $cmd\n\nThis can permanently delete data. Ask Q for explicit permission."
fi

# Privilege escalation
if echo "$cmd" | grep -qE "^sudo\s+"; then
  block "⛔ sudo blocked: $cmd\n\nPrivilege escalation requires Q's explicit permission."
fi

# Dangerous permissions
if echo "$cmd" | grep -qE "chmod\s+(-R\s+)?777"; then
  block "⛔ chmod 777 blocked: $cmd\n\nWorld-writable permissions are a security risk. Use more restrictive permissions."
fi

# Pipe to shell (blind code execution)
if echo "$cmd" | grep -qE "curl\s.*\|\s*(ba)?sh|wget\s.*\|\s*(ba)?sh"; then
  block "⛔ Pipe-to-shell blocked: $cmd\n\nBlind code execution. Download first, inspect, then run. Ask Q for permission."
fi

exit 0
