# Story Template

Stories describe user-facing value with comprehensive context for implementation.

## Required Fields

### Summary (Title)
Clear statement of what the user can do.

Format: `[Action verb] [what] [context]`

Examples:
- "Allow users to upgrade subscription tier self-service"
- "Display payment history in account settings"
- "Send email notification when document expires"

### Description

#### What / Benefit
State the user need and business value.

```
**What does the user need?**
[Clear statement of the capability or feature]

**What benefit does this provide?**
[Business value, user value, or problem solved]
```

#### Current State (if applicable)
```
**What does the user do today?**
[Current workaround or lack of capability]

**What is the expectation?**
[Desired end state]
```

#### Steps / Scenarios
Number the user journey or scenarios:

```
**Steps:**
1. User navigates to [location]
2. User clicks [action]
3. System displays [result]
4. User confirms [action]
5. System processes [outcome]
```

#### Questions
Open questions that need answers before or during implementation:

```
**Questions:**
- [ ] How should we handle [edge case]?
- [ ] What happens when [error condition]?
- [ ] Should we notify [stakeholder] when [event]?
- [ ] What's the fallback if [dependency] fails?
```

#### Affected Areas
Systems, components, or teams impacted:

```
**Affected Areas:**
- Frontend: [components]
- Backend: [services/APIs]
- Database: [tables/schemas]
- External: [integrations]
- Teams: [team names]
```

## Optional Fields

### Parent Epic
Link to parent Epic if part of larger feature.

### Acceptance Criteria
Specific, testable conditions for completion.

```
**Acceptance Criteria:**
- [ ] User can [specific action]
- [ ] System displays [specific output]
- [ ] [Error condition] shows [specific message]
```

### Technical Notes
Implementation hints or constraints.

### Links
Related tickets, documents, or designs.

## Template Output

```
Summary: [Title]

Parent Epic: [Epic key or "None"]

---

## What / Benefit

**What does the user need?**
[User need]

**What benefit does this provide?**
[Business/user value]

## Current State

**What does the user do today?**
[Current state]

**What is the expectation?**
[Desired state]

## Steps

1. [Step 1]
2. [Step 2]
3. [Step 3]

## Questions

- [ ] [Question 1]
- [ ] [Question 2]
- [ ] [Question 3]

## Affected Areas

- Frontend: [areas]
- Backend: [areas]
- Database: [areas]
- External: [areas]

---

## Acceptance Criteria (if defined)

- [ ] [Criterion 1]
- [ ] [Criterion 2]

## Technical Notes (if any)

[Notes]

## Links

- [Link 1]
- [Link 2]
```

## Notes

- Stories are discovery documents, not just task descriptions
- Questions section is critical - surfaces unknowns early
- Affected Areas helps with sprint planning and team coordination
- Steps should be user-journey focused, not implementation steps
- Keep technical details in Technical Notes, not main description
