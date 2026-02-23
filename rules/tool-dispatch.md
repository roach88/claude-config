# Tool Dispatch — When to Use What

| Need | Tool | Notes |
|------|------|-------|
| Code search (semantic) | `mgrep "query"` | Natural language |
| Code search (exact) | Grep | Regex/literal |
| File search | Glob | Path patterns |
| Web search | `mgrep --web --answer` | WebSearch blocked |
| Browser automation | `browser-tools` | CDP-based, deterministic |
| Browser (fallback) | Chrome MCP | Only if browser-tools unavailable |
| Delegated one-shot work | Task agent | Compound-engineering, stateless |
| Persistent background | tmux subagent | `cc-*` sessions, stateful |
| Code review (pre-PR) | code-reviewer-jiro | Non-negotiable gate |
| Git commits | `committer` | Safe selective staging |
| File deletion | `trash` | Recoverable via macOS Trash |
| PR creation | `gh pr create` | Jiro hook fires automatically |
| PR monitoring | `await-greptile` | Autonomous review loop |
