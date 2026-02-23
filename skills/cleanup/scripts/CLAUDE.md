# Shared guardrails: ~/.claude/CLAUDE.md + ~/.claude/rules/

Helper scripts for the `/cleanup` skill. `scan-stale-todos.sh` finds TODO/FIXME/HACK/XXX comments older than a configurable threshold by cross-referencing `grep` matches with `git log -L` blame timestamps. Output is pipe-delimited for easy parsing by the skill.

```mermaid
graph LR
  SKILL["/cleanup SKILL.md"] --> scan["scan-stale-todos.sh"]
  scan --> grep["grep -rn TODO/FIXME"]
  scan --> blame["git log -L (blame age)"]
  grep --> filter["age > threshold?"]
  blame --> filter
  filter --> output["file:line|age|date|comment"]
```

## Learnings

- `git log -1 --format='%at' -L` is slow on large repos because it traces line history. For repos with 10k+ files, consider caching blame data or limiting scan scope with `--path`.
- macOS `date -v-30d` vs GNU `date -d '30 days ago'` — the script handles both, but the macOS form must come first in the `||` chain because GNU `date -v` fails silently on some systems.
- Output uses `|` as delimiter (not `:`) because file paths and TODO comments frequently contain colons.
