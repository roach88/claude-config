#!/bin/bash
# PostToolUse hook: warn on architecture boundary violations
# Fires on Edit|Write — warns but never blocks.
# Exits silently if no .claude/architecture.md exists (zero cost for unconfigured projects).
set -euo pipefail

input=$(cat)
file_path=$(echo "$input" | jq -r '.tool_input.file_path // empty')

[ -z "$file_path" ] && exit 0

# Find project root
git_root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
arch_file="$git_root/.claude/architecture.md"

# No architecture config → exit silently
[ ! -f "$arch_file" ] && exit 0

# Make file_path relative to git root
rel_path="${file_path#$git_root/}"

# Parse architecture.md — extract layers and their allowed references
# Format: "  - name: <name>" followed by "    paths:" and "    may_reference:"
current_layer=""
current_layer_name=""
declare -A layer_paths
declare -A layer_refs

while IFS= read -r line; do
  # Match layer name
  if echo "$line" | grep -qE '^\s*-\s*name:\s*'; then
    current_layer_name=$(echo "$line" | sed 's/.*name:\s*//' | tr -d ' "'"'"'')
  fi
  # Match paths
  if echo "$line" | grep -qE '^\s*paths:\s*\['; then
    paths_val=$(echo "$line" | sed 's/.*paths:\s*\[//' | sed 's/\].*//' | tr -d ' "'"'"'')
    [ -n "$current_layer_name" ] && layer_paths[$current_layer_name]="$paths_val"
  fi
  # Match may_reference
  if echo "$line" | grep -qE '^\s*may_reference:\s*\['; then
    refs_val=$(echo "$line" | sed 's/.*may_reference:\s*\[//' | sed 's/\].*//' | tr -d ' "'"'"'')
    [ -n "$current_layer_name" ] && layer_refs[$current_layer_name]="$refs_val"
  fi
done < "$arch_file"

# Determine which layer the edited file belongs to
file_layer=""
for layer in "${!layer_paths[@]}"; do
  patterns="${layer_paths[$layer]}"
  IFS=',' read -ra pats <<< "$patterns"
  for pat in "${pats[@]}"; do
    # Convert glob to directory prefix (e.g., "scripts/**" → "scripts/")
    prefix="${pat%%/\*\*}"
    if echo "$rel_path" | grep -q "^${prefix}/"; then
      file_layer="$layer"
      break 2
    fi
  done
done

# File not in any defined layer → nothing to check
[ -z "$file_layer" ] && exit 0

# Get allowed references for this layer
allowed="${layer_refs[$file_layer]:-}"

# Check file content for references to other layers
[ ! -f "$file_path" ] && exit 0

violations=""
for other_layer in "${!layer_paths[@]}"; do
  [ "$other_layer" = "$file_layer" ] && continue

  # Check if this layer is allowed
  if echo ",$allowed," | grep -q ",$other_layer,"; then
    continue
  fi

  # Check if the edited file references files in the disallowed layer
  other_patterns="${layer_paths[$other_layer]}"
  IFS=',' read -ra other_pats <<< "$other_patterns"
  for opat in "${other_pats[@]}"; do
    other_prefix="${opat%%/\*\*}"
    if grep -qE "(source|require|import|from|use|\.\s|/)\s*['\"]?\.{0,2}/?${other_prefix}/" "$file_path" 2>/dev/null; then
      violations+="  • references ${other_prefix}/ (layer \"${other_layer}\")\n"
    fi
  done
done

if [ -n "$violations" ]; then
  echo "⚠️ ARCHITECTURE WARNING"
  echo "File: $rel_path (layer: $file_layer)"
  echo "Layer \"$file_layer\" may only reference: [${allowed:-none}]"
  echo ""
  echo -e "Violations:\n$violations"
  echo "Consider: move shared logic to an allowed layer, or update .claude/architecture.md if this boundary is wrong."
fi

exit 0
