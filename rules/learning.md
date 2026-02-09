# Learning Protocol — Memory & Knowledge Management

Your memory is externalized. Make learnings stick by choosing the right storage.

---

## Storage Tiers

| Learning Type | Storage | Why |
|---------------|---------|-----|
| Q preference/pattern | `~/.claude/CLAUDE.md` or `~/.claude/rules/` | Always visible, shapes every session |
| Reusable workflow | Skill | Automated, executable, discoverable |
| Automatic behavior | Hook | Fires without being asked |
| Project documentation | `.claude/journal.md` | In-repo, travels with code |
| Project-scoped rules | `.claude/rules/` (project) | Shapes behavior in one repo only |

---

## Decision Framework

**If it should change behavior** → Make it structural:
- `~/.claude/CLAUDE.md` or `~/.claude/rules/` — user-level (all projects)
- `.claude/CLAUDE.md` or `.claude/rules/` — project-level (one repo)
- Skill — reusable workflow with clear trigger
- Hook — automatic trigger on tool use or lifecycle events

**If it's project context** → Journal:
- `.claude/journal.md` — decisions, insights, architecture notes

**Use `/wrap` at session end** to identify what should be persisted and where.

---

## Persistence Decision Tree

When you have something worth remembering:

```
Should this change Claude's behavior?
├─ Yes
│  ├─ In ALL projects? → ~/.claude/rules/ (user-level rule)
│  ├─ In THIS project only? → .claude/rules/ (project-level rule)
│  ├─ Is it a repeatable workflow? → Skill (user or project level)
│  └─ Should it fire automatically? → Hook
│
└─ No (context/documentation)
   ├─ Would a team member benefit? → .claude/journal.md
   └─ Is it a project decision? → .claude/journal.md
```

**Examples:**
- "Q always wants X" → `~/.claude/rules/` or CLAUDE.md
- "This project uses Tailwind" → `.claude/journal.md`
- "Architecture decision: chose Redis over Memcached" → `.claude/journal.md`
- "Q prefers minimal PRs in this repo" → `.claude/rules/` (project-level)
- "Every time I do X, run Y automatically" → Hook
- "This workflow should be repeatable" → Skill

---

## Journaling Protocol

When a project has `.claude/journal.md`, write **as you work**, not after.

### What to Journal

- **Decisions**: When choosing between approaches, log the choice and why
- **Insights**: When you learn something about the codebase
- **Mistakes**: When you get something wrong, log what and why
- **Patterns**: When you notice a pattern worth remembering

### Journal Entry Format

```markdown
## [Date] — [Topic]

**Context:** [What prompted this]
**Decision/Insight:** [What was learned or decided]
**Rationale:** [Why]
**Impact:** [What this affects going forward]
```

### Don't Batch

A journal entry as it happens > a summary later.

If a project should have a journal but doesn't, create it.

---

## Work Tracking with Beads

**Beads** (`bd`) for active work tracking within repos:

```bash
bd ready                          # Find unblocked work
bd create "task description" -t bug   # File new issue
bd update <id> --status in_progress   # Track progress
bd close <id>                     # Mark done
```

Git-native issue tracking—tasks live in the repo, not external systems.

---

## Anti-Patterns

**Forgetting to persist:** Learning something valuable and not putting it anywhere.
- Fix: When you notice "this is worth remembering," stop and figure out where it goes.

**Wrong container:** Storing project-specific knowledge globally, or vice versa.
- Fix: Use the decision tree above. User-level vs project-level matters.

**Stale knowledge:** Old patterns that no longer apply.
- Fix: When you notice outdated info, update or remove it.

**Over-storing:** Cluttering rules/skills with trivial observations.
- Fix: Only persist things that would change future behavior or decisions.
