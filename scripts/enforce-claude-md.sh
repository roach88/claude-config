#!/bin/bash
# Stop hook: enforce CLAUDE.md journal updates in modified directories
# Gates session completion until architectural context is maintained
set -euo pipefail

input=$(cat)

# Loop prevention: if a Stop hook already blocked and Claude continued,
# don't block again (prevents infinite loop)
stop_hook_active=$(echo "$input" | jq -r '.stop_hook_active // false')
if [ "$stop_hook_active" = "true" ]; then
  exit 0
fi

cwd=$(echo "$input" | jq -r '.cwd // empty')
[ -z "$cwd" ] && exit 0

# Only enforce in git repos
if ! git -C "$cwd" rev-parse --git-dir > /dev/null 2>&1; then
  exit 0
fi

cd "$cwd" || exit 0

# Get files changed since last commit (staged + unstaged + untracked new files)
changed=$(git diff --name-only HEAD 2>/dev/null || git diff --name-only 2>/dev/null || echo "")
untracked=$(git ls-files --others --exclude-standard 2>/dev/null || echo "")
all_changed=$(printf '%s\n%s' "$changed" "$untracked" | sort -u | grep -v '^$' || true)

[ -z "$all_changed" ] && exit 0

# Extract directories that had code changes (not CLAUDE.md or docs-only changes)
code_dirs=""
while IFS= read -r file; do
  # Skip CLAUDE.md files themselves
  case "$file" in */CLAUDE.md|CLAUDE.md) continue ;; esac
  # Skip non-code files
  case "$file" in
    *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs|*.py|*.rs|*.go|*.java|*.rb|*.swift|*.kt)
      dir=$(dirname "$file")
      code_dirs=$(printf '%s\n%s' "$code_dirs" "$dir")
      ;;
  esac
done <<< "$all_changed"

code_dirs=$(echo "$code_dirs" | sort -u | grep -v '^$' || true)
[ -z "$code_dirs" ] && exit 0

# Check which directories are missing CLAUDE.md updates
needs_update=""
while IFS= read -r dir; do
  [ -z "$dir" ] && continue
  # Was CLAUDE.md in this dir also modified?
  if ! echo "$all_changed" | grep -q "^${dir}/CLAUDE.md$"; then
    # For root directory, check just CLAUDE.md
    if [ "$dir" = "." ] && echo "$all_changed" | grep -q "^CLAUDE.md$"; then
      continue
    fi
    needs_update+="  - $dir/"$'\n'
  fi
done <<< "$code_dirs"

if [ -n "$needs_update" ]; then
  cat >&2 <<EOF
📓 You modified code in these directories but didn't update their CLAUDE.md:

${needs_update}
For each directory: create or UPDATE (never overwrite) a CLAUDE.md with:
1. 3-5 sentence summary of what this module does and WHY it exists
2. Mermaid diagram of key conceptual relationships (not every import)
3. Gotchas section for non-obvious behavior, constraints, or past decisions

Add any learnings from the work you just did. Focus on what someone
new to this directory would need to know.
EOF
  exit 2
fi

exit 0
