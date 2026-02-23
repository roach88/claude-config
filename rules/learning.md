# Learning Protocol

## Storage Tiers

| Type | Storage |
|------|---------|
| Q preference/pattern | `~/.claude/CLAUDE.md` or `~/.claude/rules/` |
| Reusable workflow | Skill |
| Automatic behavior | Hook |
| Project context | `.claude/journal.md` |
| Project-scoped rules | `.claude/rules/` (project) |

Behavior change → structural. Project context → journal. `/wrap` at session end.

---

## Journal Format

```markdown
## [Date] — [Topic]
**Context:** [What prompted this]
**Decision/Insight:** [What]
**Rationale:** [Why]
**Impact:** [Going forward]
```

Write as you work, not after. If project needs journal, create it.
