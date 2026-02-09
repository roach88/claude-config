#!/bin/bash
# PostToolUse hook: advisory warnings for code quality issues
# These don't block — Claude can self-correct in the moment
set -euo pipefail

input=$(cat)
file_path=$(echo "$input" | jq -r '.tool_input.file_path // empty')

[ -z "$file_path" ] || [ ! -f "$file_path" ] && exit 0

warnings=""
warn() {
  local label="$1" detail="$2"
  warnings+=$'\n'"⚠️ $label: $detail"
}

case "$file_path" in
  *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs)
    # New TODOs/FIXMEs/HACKs (agent shouldn't be leaving these)
    todos=$(grep -nE "(TODO|FIXME|HACK|XXX):" "$file_path" 2>/dev/null | head -5 || true)
    if [ -n "$todos" ]; then
      warn "TODO/FIXME/HACK comments" "resolve these or document why they're deferred:\n$todos"
    fi

    # Explicit 'any' type usage
    anys=$(grep -nE ":\s*any\\b|as\s+any\\b|<any>" "$file_path" 2>/dev/null | head -5 || true)
    if [ -n "$anys" ]; then
      warn "TypeScript 'any' usage" "consider using a specific type:\n$anys"
    fi

    # eslint-disable without explanation
    eslint=$(grep -nE "eslint-disable" "$file_path" 2>/dev/null | grep -v "//" | head -5 || true)
    if [ -n "$eslint" ]; then
      warn "eslint-disable without comment" "add a reason for the disable:\n$eslint"
    fi

    # Exported functions without JSDoc
    exports=$(grep -nE "^export (async )?function |^export const .* = (async )?\(" "$file_path" 2>/dev/null || true)
    if [ -n "$exports" ]; then
      missing_docs=""
      while IFS= read -r line; do
        lineno=$(echo "$line" | cut -d: -f1)
        prev_line=$((lineno - 1))
        if [ "$prev_line" -gt 0 ]; then
          prev=$(sed -n "${prev_line}p" "$file_path" 2>/dev/null || true)
          if ! echo "$prev" | grep -qE "^\s*\*/$|^\s*\*|^\s*/\*\*"; then
            missing_docs+=$'\n'"  $line"
          fi
        fi
      done <<< "$exports"
      if [ -n "$missing_docs" ]; then
        warn "Exported functions without JSDoc" "add documentation:$missing_docs"
      fi
    fi
    ;;

  *.py)
    # New TODOs
    todos=$(grep -nE "(TODO|FIXME|HACK|XXX):" "$file_path" 2>/dev/null | head -5 || true)
    if [ -n "$todos" ]; then
      warn "TODO/FIXME/HACK comments" "resolve these or document why they're deferred:\n$todos"
    fi

    # Public functions without docstrings
    funcs=$(grep -nE "^def [^_]|^    def [^_]" "$file_path" 2>/dev/null || true)
    if [ -n "$funcs" ]; then
      missing_docs=""
      while IFS= read -r line; do
        lineno=$(echo "$line" | cut -d: -f1)
        next_line=$((lineno + 1))
        next=$(sed -n "${next_line}p" "$file_path" 2>/dev/null || true)
        if ! echo "$next" | grep -qE '^\s*"""' && ! echo "$next" | grep -qE "^\s*'''"; then
          missing_docs+=$'\n'"  $line"
        fi
      done <<< "$funcs"
      if [ -n "$missing_docs" ]; then
        warn "Public functions without docstrings" "add documentation:$missing_docs"
      fi
    fi

    # noqa without explanation
    noqa=$(grep -nE "# noqa\s*$" "$file_path" 2>/dev/null | head -5 || true)
    if [ -n "$noqa" ]; then
      warn "noqa without explanation" "specify what's being suppressed (e.g. # noqa: E501):\n$noqa"
    fi

    # type: ignore without explanation
    typeignore=$(grep -nE "# type:\s*ignore\s*$" "$file_path" 2>/dev/null | head -5 || true)
    if [ -n "$typeignore" ]; then
      warn "type: ignore without explanation" "add specific error code:\n$typeignore"
    fi
    ;;
esac

if [ -n "$warnings" ]; then
  echo -e "$warnings"
fi

exit 0
