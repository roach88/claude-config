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
  block "⛔ Destructive git operation blocked: $cmd\n\nAlternatives:\n• Safe force push: git push --force-with-lease (won't overwrite others' work)\n• Undo last commit (keep changes): git reset --soft HEAD~1\n• Stash instead of clean: git stash\n• Recover lost commits: git reflog\n\nAsk Q for explicit permission if you need the original command."
fi

# git rebase (can rewrite history)
if echo "$cmd" | grep -qE "git\s+rebase\s+" && ! echo "$cmd" | grep -qE "git\s+rebase\s+--abort"; then
  block "⛔ Git rebase blocked: $cmd\n\nAlternatives:\n• Merge instead: git merge <branch> (preserves history)\n• Abort a rebase in progress: git rebase --abort (this IS allowed)\n• Squash on merge: git merge --squash <branch>\n\nAsk Q for explicit permission if rebase is intentional."
fi

# Database destruction
if echo "$cmd" | grep -qiE "(DROP\s+(TABLE|DATABASE|SCHEMA|INDEX)|TRUNCATE\s+TABLE|DELETE\s+FROM\s+\S+\s*$|DELETE\s+FROM\s+\S+\s*;)"; then
  block "⛔ Destructive database operation blocked: $cmd\n\nAlternatives:\n• Add a WHERE clause: DELETE FROM table WHERE condition\n• Wrap in a transaction: BEGIN; ... ROLLBACK; (test first)\n• Use a migration framework instead of raw SQL\n• Back up first: pg_dump / mysqldump\n\nAsk Q for explicit permission if bulk deletion is intentional."
fi

# Privilege escalation
if echo "$cmd" | grep -qE "^sudo\s+"; then
  block "⛔ sudo blocked: $cmd\n\nAlternatives:\n• Install via brew (no sudo needed): brew install <package>\n• Use user-local installs: pip install --user, npm install (no -g)\n• Ask Q to run the command directly in their terminal\n\nQ must explicitly approve any sudo usage."
fi

# Dangerous permissions
if echo "$cmd" | grep -qE "chmod\s+(-R\s+)?777"; then
  block "⛔ chmod 777 blocked: $cmd\n\nUse specific permissions instead:\n• chmod 755 — owner rwx, others rx (directories, scripts)\n• chmod 644 — owner rw, others r (regular files)\n• chmod 700 — owner only (private dirs like ~/.ssh)\n• chmod 600 — owner only (private files like keys)"
fi

# Pipe to shell (blind code execution)
if echo "$cmd" | grep -qE "curl\s.*\|\s*(ba)?sh|wget\s.*\|\s*(ba)?sh"; then
  block "⛔ Pipe-to-shell blocked: $cmd\n\nSafe alternative — download, inspect, then run:\n1. curl -fsSL <url> -o install.sh\n2. cat install.sh  # review the script\n3. bash install.sh  # run after inspection\n\nAsk Q for permission after they've reviewed the script."
fi

exit 0
