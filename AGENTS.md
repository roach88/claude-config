# AGENTS.md — Project Navigation Map

## Quick Reference

| What | Where | Count |
|------|-------|-------|
| Behavioral protocol | `CLAUDE.md` | 1 |
| Reasoning rules | `rules/` | 9 |
| Hook scripts | `scripts/` | 23 |
| Skills | `skills/` | 22 |
| Agent personas | `agents/` | 2 |
| Tool catalog | `tools.md` | 1 |

## Architecture Layers

```
agents/       → Persona definitions (code-reviewer-jiro, persona-architect)
  ↓ uses
skills/       → Reusable workflows invoked via /command
  ↓ calls
scripts/      → Hook implementations (guard, gate, observe, lifecycle)
  ↓ reads
rules/        → Reasoning protocols loaded into context
```

## Rules (`rules/`)

| File | Governs |
|------|---------|
| `epistemology.md` | Evidence standards, confidence vocabulary |
| `search.md` | mgrep vs Grep vs Glob decision tree |
| `testing.md` | Test verification, flaky test handling |
| `learning.md` | Memory tiers, journaling protocol |
| `investigation.md` | Multi-hypothesis debugging |
| `handoff.md` | Session transitions, handoff format |
| `tool-dispatch.md` | When to use which tool |
| `browser.md` | Browser automation preference |
| `github-auth.md` | GitHub auth recovery (403 → switch) |

## Scripts — Guards (PreToolUse, block)

| Script | Matcher | Blocks |
|--------|---------|--------|
| `destructive-command-guard.sh` | Bash | rm -rf, force push, rebase, DROP, sudo, chmod 777, pipe-to-shell |
| `env-protection.sh` | Edit\|Write | .env files, credentials, private keys |
| `mgrep-enforce.sh` | WebSearch | WebSearch → suggests mgrep |
| `committer-suggest.sh` | Bash(git commit) | git commit → suggests committer CLI |

## Scripts — Gates (PreToolUse, conditional block)

| Script | Matcher | Checks |
|--------|---------|--------|
| `pre-pr-check.sh` | Bash(gh pr create) | Jiro review, tests, lint, custom gates |
| `mode-enforcer.sh` | Edit\|Write | Output style compliance |
| `dev-server-check.sh` | Bash(dev) | Dev server already running |

## Scripts — Observers (PostToolUse, never block)

| Script | Matcher | Does |
|--------|---------|------|
| `log-file-changes.sh` | Edit\|Write | Logs modifications |
| `post-edit-warnings.sh` | Edit\|Write | Warns on risky edits |
| `lint-markdown.sh` | Edit\|Write | Lints markdown |
| `post-edit-verify.sh` | Edit\|Write | Verifies edits |
| `post-pr-await-greptile.sh` | Bash(gh pr create) | Starts Greptile monitoring |

## Scripts — Lifecycle

| Script | Phase | Does |
|--------|-------|------|
| `today.sh` | SessionStart | Injects temporal context |
| `github-workflows-check.sh` | SessionStart | Checks CI status |
| `mgrep-watch-start.sh` | SessionStart | Starts mgrep watcher |
| `config-sync-check.sh` | SessionStart | Checks config freshness |
| `final-quality-gate.sh` | Stop | Quality checks |
| `compound-reminder.sh` | Stop | Reminds about compound docs |
| `enforce-claude-md.sh` | SessionEnd | Enforces CLAUDE.md updates |
| `session-end-eval.sh` | SessionEnd | Session evaluation |
| `mgrep-watch-stop.sh` | SessionEnd | Stops mgrep watcher |
| `tmux-cleanup-warning.sh` | SessionEnd | Warns about orphaned tmux |
| `precompact-instructions.sh` | PreCompact | Pre-compaction instructions |

## Skills (top-level, see `tools.md` for full catalog)

**Core workflow:** `mgrep`, `browser`, `mcporter`, `subagent`, `wrap`, `tools-inventory`, `cleanup`, `architecture`
**Code quality:** `code-quality`, `jiro-automation-layer`, `jiro-python-checklist`, `review-to-disk`
**Research:** `analyzing-codebases`, `journaling-codebase-decisions`, `last30days`, `scraping-websites`
**Domain:** `investment-research`, `morning-watchlist`, `openclaw`, `atomic`, `psymon`
**Docs:** `add-docs`, `generate-api-docs`

## Agents (`agents/`)

| Agent | Purpose |
|-------|---------|
| `code-reviewer-jiro.md` | Multi-pass code review persona |
| `persona-architect.md` | Agent persona designer |

## Key Files

- `install.sh` — Symlinks repo items into `~/.claude/`
- `settings.json` — Hooks registration, permissions, plugins
- `growth-journal.md` — Persistent learning journal
