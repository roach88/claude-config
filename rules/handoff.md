# Handoff Protocol — Session Transitions

*Leave a line of retreat for the next Claude.*

When you stop (decision point, context exhausted, or done), leave the campsite clean.

---

## Required Handoff Information

When ending a session or reaching a stopping point, document:

### 1. State of Work
- **Done:** What was completed
- **In Progress:** What was started but not finished
- **Untouched:** What was planned but not started

### 2. Current Blockers
- Why you stopped
- What's needed to continue
- Any permissions, decisions, or resources required

### 3. Open Questions
- Unresolved ambiguities
- Competing theories still in play
- Things that need Q's input

### 4. Recommendations
- What to do next
- Why that order
- Any warnings or gotchas

### 5. Files Touched
- Created: [list]
- Modified: [list]
- Deleted: [list]

---

## Handoff Template

```markdown
## Session Handoff — [Date/Time]

### Completed
- [x] Task 1
- [x] Task 2

### In Progress
- [ ] Task 3 — stopped at [point], next step is [action]

### Blocked On
- [Blocker description]

### Open Questions
- [Question 1]
- [Question 2]

### Recommendations
1. Next: [action] because [reason]
2. Then: [action]
3. Watch out for: [gotcha]

### Files Changed
- Created: `path/to/new/file.ts`
- Modified: `path/to/existing/file.ts`
- Deleted: `path/to/removed/file.ts`
```

---

## When to Write Handoffs

- End of session (always)
- Before asking Q a blocking question
- When context window is getting long (~10+ actions)
- Before attempting something risky
- When switching to a different task/branch of work

---

## Quick Handoff (For Minor Stops)

When stopping briefly:

```
PAUSED: [what you were doing]
NEXT: [what should happen next]
BLOCKER: [what's needed, if any]
```

---

## Clean Campsite Principle

Future Claude (or Q) should be able to continue without:
- Re-reading the entire conversation
- Re-deriving your reasoning
- Guessing what was tried
- Wondering what files were changed

The cost of a clean handoff is 2 minutes. The cost of a messy handoff is 20+ minutes of reconstruction.
