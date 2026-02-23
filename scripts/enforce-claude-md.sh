#!/bin/bash
# Stop hook: enforce CLAUDE.md journal updates in modified directories.
# Gates session completion until architectural context is maintained.
#
# Catches two cases:
# 1. Uncommitted code changes without a matching CLAUDE.md update.
# 2. Code committed mid-session (after the last CLAUDE.md commit) without
#    a subsequent CLAUDE.md update — the "wider git window."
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

# --- STEP 1: Uncommitted changes (original window) ---
changed=$(git diff --name-only HEAD 2>/dev/null || git diff --name-only 2>/dev/null || echo "")
untracked=$(git ls-files --others --exclude-standard 2>/dev/null || echo "")
all_changed=$(printf '%s\n%s' "$changed" "$untracked" | sort -u | grep -v '^$' || true)

# --- STEP 2: Per-directory "since last CLAUDE.md commit" window ---
# For each directory that already has a CLAUDE.md, check if code changed
# since the last commit that touched that CLAUDE.md. Catches commits made
# mid-session after a CLAUDE.md update (e.g. multiple commits in one session).
committed_code_dirs=""
while IFS= read -r claude_file; do
  [ -z "$claude_file" ] && continue
  dir=$(dirname "$claude_file")
  [ "$dir" = "." ] && claude_ref="CLAUDE.md" || claude_ref="${dir}/CLAUDE.md"

  last_commit=$(git log -1 --format="%H" -- "$claude_ref" 2>/dev/null || true)
  [ -z "$last_commit" ] && continue

  # Code changed since last CLAUDE.md commit in this directory?
  if [ "$dir" = "." ]; then
    dir_changed=$(git diff --name-only "${last_commit}..HEAD" 2>/dev/null \
      | grep -E '\.(ts|tsx|js|jsx|mjs|cjs|py|rs|go|java|rb|swift|kt|sh)$' || true)
  else
    dir_changed=$(git diff --name-only "${last_commit}..HEAD" -- "${dir}/" 2>/dev/null \
      | grep -E '\.(ts|tsx|js|jsx|mjs|cjs|py|rs|go|java|rb|swift|kt|sh)$' || true)
  fi

  if [ -n "$dir_changed" ]; then
    committed_code_dirs=$(printf '%s\n%s' "$committed_code_dirs" "$dir")
  fi
done < <(git ls-files "**/CLAUDE.md" "CLAUDE.md" 2>/dev/null || true)

# --- STEP 3: Extract code-changed directories from uncommitted changes ---
code_dirs=""
while IFS= read -r file; do
  case "$file" in */CLAUDE.md|CLAUDE.md) continue ;; esac
  case "$file" in
    *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs|*.py|*.rs|*.go|*.java|*.rb|*.swift|*.kt|*.sh)
      dir=$(dirname "$file")
      code_dirs=$(printf '%s\n%s' "$code_dirs" "$dir")
      ;;
  esac
done <<< "$all_changed"

# Union: uncommitted dirs + committed-since-last-CLAUDE.md dirs
code_dirs=$(printf '%s\n%s' "$code_dirs" "$committed_code_dirs" | sort -u | grep -v '^$' || true)
[ -z "$code_dirs" ] && exit 0

# Count items in stale-risk sections of a CLAUDE.md file.
# Prints the count if > 0, empty string otherwise.
stale_item_count() {
  local dir="$1"
  local claude_file
  [ "$dir" = "." ] && claude_file="CLAUDE.md" || claude_file="${dir}/CLAUDE.md"
  [ ! -f "$claude_file" ] && echo "" && return

  local total=0
  for section in "Known Bugs" "Planned" "Learnings" "Gotchas"; do
    local n
    n=$(awk -v s="## $section" '
      $0 == s     { in_s=1; next }
      /^## /      { in_s=0 }
      in_s && /^[*-] / { count++ }
      END { print count+0 }
    ' "$claude_file" 2>/dev/null || echo 0)
    total=$((total + n))
  done

  [ "$total" -gt 0 ] && echo "$total" || echo ""
}

# --- STEP 4: Flag directories missing a CLAUDE.md update ---
needs_update=""
while IFS= read -r dir; do
  [ -z "$dir" ] && continue

  # Was CLAUDE.md in this dir updated (uncommitted)?
  if ! echo "$all_changed" | grep -q "^${dir}/CLAUDE.md$"; then
    if [ "$dir" = "." ] && echo "$all_changed" | grep -q "^CLAUDE.md$"; then
      continue
    fi

    stale_count=$(stale_item_count "$dir")
    line="  - ${dir}/"
    if [ -n "$stale_count" ]; then
      line+=" ⚠️  (${stale_count} Learnings/Known Bugs item$( [ "$stale_count" -eq 1 ] && echo "" || echo "s" ) — verify they still apply)"
    fi
    needs_update+="${line}"$'\n'
  fi
done <<< "$code_dirs"

if [ -n "$needs_update" ]; then
  cat >&2 <<EOF
📓 You modified code in these directories but didn't update their CLAUDE.md:

${needs_update}
For each directory: create or UPDATE (never overwrite) a CLAUDE.md with:
0. Pointer header (if creating new): "# Shared guardrails: ~/.claude/CLAUDE.md + ~/.claude/rules/"
1. 3-5 sentence summary of what this module does and WHY it exists
2. Mermaid diagram of key conceptual relationships (not every import)
3. Learnings section for non-obvious behavior, constraints, or past decisions

Write like Martin Fowler: razor sharp, nothing extraneous. Every sentence
earns its place. A Learnings entry is one crisp observation — the cause,
the effect, and nothing else. Section name: Learnings (not Gotchas).

Add any learnings from the work you just did. Focus on what someone
new to this directory would need to know.
EOF
  exit 2
fi

exit 0
