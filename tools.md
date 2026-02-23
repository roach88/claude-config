# Tool Inventory

Complete catalog of available tools, CLIs, skills, hooks, and agents.

---

## CLI Tools (`~/bin/`)

### Browser & Automation
| Tool | Purpose |
|------|---------|
| `browser-tools` | CDP-based browser automation (Steinberger port) |
| `chrome-cdp` | Launch Chrome with remote debugging |
| `committer` | Safe git commit with selective staging |

### Investment Research
| Tool | Purpose |
|------|---------|
| `comps` | Comparable company analysis |
| `dcf-inputs` | DCF model inputs |
| `earnings` | Earnings data |
| `holders` | Institutional holders |
| `insiders` | Insider trading activity |
| `macd` | MACD technical indicator |
| `market` | Market overview |
| `quote` | Stock quote |
| `screen` | Stock screener |
| `stock` | Stock fundamentals |
| `technicals` | Technical analysis |

---

## MCP Servers

| Server | Access | Notes |
|--------|--------|-------|
| buttondown | `mcporter call buttondown.*` or MCP direct | Newsletter management |
| context7 | `mcporter call context7.*` or MCP direct | Library docs |
| greptile | MCP direct only (plugin-based) | Code review, PR analysis |
| linear | `linear-cli` skill (plugin-based) | Issue tracking |
| claude-in-chrome | MCP direct | Browser automation (fallback) |

---

## Skills

### Core Workflow
| Skill | Purpose |
|-------|---------|
| `mgrep` | Semantic code search + web search |
| `browser` | CDP browser automation |
| `mcporter` | MCP tools as CLI |
| `subagent` | Persistent tmux sessions |
| `wrap` | Session end reflection |
| `tools-inventory` | This catalog |
| `cleanup` | Codebase garbage collection (stale TODOs, orphans, broken refs) |
| `architecture` | Boundary discovery and enforcement |

### Code Quality
| Skill | Purpose |
|-------|---------|
| `code-quality` | General correctness rules |
| `jiro-automation-layer` | Automated mechanical verification |
| `jiro-python-checklist` | Python review checklist |
| `review-to-disk` | Multi-agent review to files |
### Project Management
| Skill | Purpose |
|-------|---------|
| `journaling-codebase-decisions` | Maintain .claude/journal.md |
| `analyzing-codebases` | Deep codebase analysis |
| `await-greptile` | Auto PR review monitor |
| `linear-cli` | Linear issue management |

### Documentation
| Skill | Purpose |
|-------|---------|
| `add-docs` | Add docstrings to source files |
| `generate-api-docs` | Generate HTML API docs |

### Domain-Specific
| Skill | Purpose |
|-------|---------|
| `investment-research` | SaaS investment analysis |
| `morning-watchlist` | Morning stock analysis |
| `openclaw` | OpenClaw trading system |
| `scraping-websites` | Firecrawl web scraping |
| `last30days` | 30-day topic research |
| `psymon` | ADHD productivity coach |
| `atomic` | Atomism framework |

---

## Compound Engineering Agents

### Workflows
`plan`, `work`, `review`, `brainstorm`, `compound`

### Review Agents
`kieran-python-reviewer`, `kieran-typescript-reviewer`, `performance-oracle`, `security-sentinel`, `architecture-strategist`, `data-integrity-guardian`, `code-simplicity-reviewer`, `dhh-rails-reviewer`, `agent-native-reviewer`

### Research Agents
`framework-docs-researcher`, `best-practices-researcher`, `git-history-analyzer`, `repo-research-analyst`, `learnings-researcher`

### Special
`resolve_todo_parallel`, `resolve_pr_parallel`, `reproduce-bug`, `lint`, `changelog`, `triage`, `lfg`, `agent-browser`, `frontend-design`, `gemini-imagegen`

---

## Hooks

### SessionStart
| Hook | Purpose |
|------|---------|
| `today.sh` | Inject temporal context |
| `github-workflows-check.sh` | Check CI status |
| `mgrep-watch-start.sh` | Start mgrep watcher |

### PreToolUse
| Hook | Matcher | Purpose |
|------|---------|---------|
| `destructive-command-guard.sh` | Bash | Block rm -rf, force push, etc. |
| `env-protection.sh` | Edit\|Write | Protect .env files |
| `mode-enforcer.sh` | Edit\|Write | Enforce output mode |
| `dev-server-check.sh` | Bash(dev) | Check dev server |
| `pre-pr-check.sh` | Bash(gh pr create) | Configurable pre-PR gates (review, tests, lint, custom) |
| `mgrep-enforce.sh` | WebSearch | Block WebSearch, suggest mgrep |
| `committer-suggest.sh` | Bash(git commit) | Suggest committer CLI |

### PostToolUse
| Hook | Matcher | Purpose |
|------|---------|---------|
| `log-file-changes.sh` | Edit\|Write | Log file modifications |
| `post-edit-warnings.sh` | Edit\|Write | Warn on risky edits |
| `lint-markdown.sh` | Edit\|Write | Lint markdown files |
| `post-edit-verify.sh` | Edit\|Write | Verify edits |
| `architecture-check.sh` | Edit\|Write | Warn on architecture boundary violations |
| `post-pr-await-greptile.sh` | Bash(gh pr create) | Start Greptile monitoring |

### Stop
| Hook | Purpose |
|------|---------|
| `final-quality-gate.sh` | Quality checks |
| `enforce-claude-md.sh` | Enforce CLAUDE.md updates |
| `compound-reminder.sh` | Remind about compound docs |

### SessionEnd
| Hook | Purpose |
|------|---------|
| `session-end-eval.sh` | Session evaluation |
| `mgrep-watch-stop.sh` | Stop mgrep watcher |
| `tmux-cleanup-warning.sh` | Warn about orphaned tmux sessions |

### PreCompact
| Hook | Purpose |
|------|---------|
| `precompact-instructions.sh` | Pre-compaction instructions |

---

## Rules Files

| Rule | Purpose |
|------|---------|
| `epistemology.md` | Evidence standards, confidence vocabulary |
| `search.md` | mgrep vs Grep vs Glob |
| `testing.md` | Test verification protocol |
| `learning.md` | Memory tiers, journaling |
| `investigation.md` | Multi-hypothesis debugging |
| `handoff.md` | Session transitions |
| `tool-dispatch.md` | When to use which tool |
| `browser.md` | Browser automation preference |
| `github-auth.md` | GitHub auth recovery |
