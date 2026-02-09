# Epic Template

Epics are organizational containers for related Stories. Keep them minimal.

## Required Fields

### Summary (Title)
Brief, descriptive title for the feature/initiative.

Format: `[Feature Area] Brief description`

Examples:
- "NPO: Self-service subscription management"
- "Auth: SSO integration for enterprise customers"
- "Payments: Multi-currency support"

### Labels
Categorization tags for filtering and organization.

Common label patterns:
- Feature area: `payments`, `auth`, `onboarding`
- Initiative: `Q1-goals`, `compliance`, `technical-debt`
- Team: `platform`, `growth`, `infra`

## Optional Fields

### Parent (Initiative)
Link to parent Initiative if part of larger organizational effort.

### Due Date
Target completion date for the Epic.

### Sprint Assignments
Which sprints will work on Stories under this Epic.

## Template Output

```
Summary: [Title]

Labels: [label1], [label2]

Parent Initiative: [Initiative key or "None"]

Due Date: [Date or "TBD"]

Description:
[Optional 1-2 sentence description of the Epic's scope. Often left blank since Stories contain the detail.]
```

## Notes

- Epics are containers, not detailed specifications
- All detail lives in child Stories
- Keep Epic description minimal or empty
- Labels are the primary organizational mechanism
- Due dates are targets, not commitments
