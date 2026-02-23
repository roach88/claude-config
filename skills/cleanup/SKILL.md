# /cleanup — Codebase Garbage Collection

Scan for accumulated entropy and optionally fix it. Finds stale TODOs, orphaned test fixtures, broken doc references, and dead symlinks.

## Trigger

User says: "cleanup", "scan for stale", "find dead code", "orphaned files", "broken links"

## Arguments

- `--dry-run` — Report only, make no changes (default for headless)
- `--auto-pr` — Headless mode: create branch, commit fixes, open PR
- `--days N` — TODO staleness threshold (default: 30)
- `--path <dir>` — Scope scan to a subdirectory

## Procedure

### 1. Detect git root

```bash
git_root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
cd "$git_root"
```

### 2. Scan for stale TODOs

Run the helper script to find TODO/FIXME/HACK/XXX comments older than the threshold:

```bash
bash skills/cleanup/scripts/scan-stale-todos.sh --days ${DAYS:-30} "${PATH:-.}"
```

Output format: `file:line|age|date|comment`

Report findings as a table. For each stale TODO, suggest: resolve it, convert to an issue, or remove if no longer relevant.

### 3. Scan for orphaned test fixtures

Find fixture/factory files not imported by any test:

```bash
# Find fixture files
fixtures=$(find . -path '*/fixtures/*' -o -path '*/factories/*' -o -path '*/__fixtures__/*' | grep -v node_modules)

# For each, check if any test file references it
for f in $fixtures; do
  basename=$(basename "$f")
  name="${basename%.*}"
  if ! grep -rql "$name" --include='*test*' --include='*spec*' --include='*_test.*' . 2>/dev/null; then
    echo "ORPHAN: $f"
  fi
done
```

### 4. Scan for broken doc references

Find markdown links to local files that don't exist:

```bash
# Extract [text](path) links from markdown, check targets
grep -rn --include='*.md' -oE '\[.*?\]\([^http][^)]+\)' . | while IFS= read -r match; do
  file=$(echo "$match" | cut -d: -f1)
  path=$(echo "$match" | grep -oE '\([^)]+\)' | tr -d '()')
  # Strip anchor fragments
  path="${path%%#*}"
  # Resolve relative to file's directory
  dir=$(dirname "$file")
  if [ -n "$path" ] && [ ! -e "$dir/$path" ] && [ ! -e "$path" ]; then
    echo "BROKEN: $file → $path"
  fi
done
```

### 5. Scan for dead symlinks

```bash
find . -type l ! -exec test -e {} \; -print 2>/dev/null | grep -v node_modules
```

### 6. Report

Present findings as a grouped report:

```
## Cleanup Report

### Stale TODOs (N found, threshold: 30 days)
| File:Line | Age | Date | Comment |
|-----------|-----|------|---------|

### Orphaned Test Fixtures (N found)
- path/to/fixture.json

### Broken Doc References (N found)
- file.md → missing/path.md

### Dead Symlinks (N found)
- path/to/link → (target missing)
```

### 7. Act (unless --dry-run)

In interactive mode: ask Q which items to fix before acting.

In `--auto-pr` mode:
1. Create branch: `git checkout -b cleanup/$(date +%Y%m%d)`
2. Remove dead symlinks and orphaned fixtures
3. Remove or resolve stale TODOs (delete the comment line)
4. Fix or remove broken doc references
5. Commit and open PR: `gh pr create --title "chore: automated cleanup" --body "..."`

## Headless Scheduling

Run weekly via cron or launchd:

```bash
claude -p \
  --permission-mode dontAsk \
  --no-session-persistence \
  "run /cleanup --auto-pr"
```

### macOS launchd plist

Save as `~/Library/LaunchAgents/com.claude.cleanup.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>com.claude.cleanup</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/bash</string>
    <string>-c</string>
    <string>cd /path/to/project && claude -p --permission-mode dontAsk --no-session-persistence "run /cleanup --auto-pr"</string>
  </array>
  <key>StartCalendarInterval</key>
  <dict>
    <key>Weekday</key>
    <integer>1</integer>
    <key>Hour</key>
    <integer>9</integer>
    <key>Minute</key>
    <integer>0</integer>
  </dict>
</dict>
</plist>
```

Load: `launchctl load ~/Library/LaunchAgents/com.claude.cleanup.plist`
