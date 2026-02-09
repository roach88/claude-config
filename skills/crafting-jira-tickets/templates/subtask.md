# Subtask Template

Subtasks are implementation details under a parent Story. Keep them concise and execution-focused.

## Required Fields

### Parent Story
**REQUIRED** - Subtasks cannot exist without a parent.

Format: `[PROJECT-123]` (Jira issue key)

### Summary (Title)
Brief description of the specific work.

Format: `[Action verb] [specific task]`

Examples:
- "Add migration for subscription_tier column"
- "Implement SubscriptionService.upgrade() method"
- "Write unit tests for tier validation"
- "Update API documentation for upgrade endpoint"

### Description
Brief context with references to existing patterns.

```
[1-2 sentence description of what needs to be done]

**Reference patterns:**
- See [file/component] for similar implementation
- Follow pattern from [related ticket]

**Related:**
- Blocked by: [ticket]
- Blocks: [ticket]
- Related: [ticket]
```

## Optional Fields

### Assignee
Who will do this work.

### Story Points / Estimate
Size estimate (if team uses them on subtasks).

### Labels
Additional categorization (usually inherited from parent).

## Template Output

```
Summary: [Title]

Parent: [PROJ-123]

---

## Description

[Brief description of the work]

## References

- Pattern: [reference to similar code/implementation]
- Docs: [relevant documentation]

## Related Tickets

- Blocked by: [ticket or "None"]
- Blocks: [ticket or "None"]
- Related: [tickets]

## Notes (if any)

[Implementation notes or constraints]
```

## Notes

- Subtasks assume context from parent Story - don't repeat it
- Reference existing patterns rather than explaining from scratch
- Link related tickets for dependency tracking
- Keep scope small - hours to 1-2 days max
- One assignee, one focus area per subtask
- If subtask grows complex, consider splitting or promoting to Story
