#!/bin/bash
# Scans for stale TODOs older than a threshold (default: 30 days)
# Usage: scan-stale-todos.sh [--days N] [path]
set -euo pipefail

days=30
search_path="."

while [[ $# -gt 0 ]]; do
  case "$1" in
    --days) days="$2"; shift 2 ;;
    *) search_path="$1"; shift ;;
  esac
done

threshold=$(date -v-${days}d +%s 2>/dev/null || date -d "${days} days ago" +%s)

# Find TODO/FIXME/HACK/XXX comments with git blame age
grep -rn --include='*.sh' --include='*.py' --include='*.rb' --include='*.js' --include='*.ts' \
  --include='*.tsx' --include='*.jsx' --include='*.rs' --include='*.go' --include='*.md' \
  -E '(TODO|FIXME|HACK|XXX)' "$search_path" 2>/dev/null | while IFS=: read -r file line _rest; do
  # Get blame timestamp for this line
  blame_epoch=$(git log -1 --format='%at' -L "${line},${line}:${file}" 2>/dev/null | head -1)

  if [ -n "$blame_epoch" ] && [ "$blame_epoch" -lt "$threshold" ]; then
    blame_date=$(date -r "$blame_epoch" '+%Y-%m-%d' 2>/dev/null || date -d "@$blame_epoch" '+%Y-%m-%d')
    age_days=$(( ($(date +%s) - blame_epoch) / 86400 ))
    echo "${file}:${line}|${age_days}d|${blame_date}|${_rest}"
  fi
done
