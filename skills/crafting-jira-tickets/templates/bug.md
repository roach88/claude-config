# Bug Template

Bugs describe defects with clear problem statements and potential solutions.

## Required Fields

### Summary (Title)
Clear statement of what's broken.

Format: `[Area] [Problem description]`

Examples:
- "Checkout: Payment fails silently when card expires"
- "Auth: SSO redirect loop on mobile browsers"
- "Reports: Export CSV missing header row"

### Description

#### Problem Statement
Clear description of the defect:

```
**What's happening:**
[Observable behavior]

**Expected behavior:**
[What should happen instead]

**Impact:**
[Who is affected, how severely]
```

#### Reproduction Steps
How to trigger the bug:

```
**Steps to reproduce:**
1. [Step 1]
2. [Step 2]
3. [Step 3]
4. Observe: [what you see]

**Environment:**
- Browser/Device: [if relevant]
- User type: [if relevant]
- Data conditions: [if relevant]
```

#### Solutions
Numbered list of potential fixes:

```
**Potential solutions:**

1. [Solution 1]
   - Pros: [benefits]
   - Cons: [drawbacks]

2. [Solution 2]
   - Pros: [benefits]
   - Cons: [drawbacks]

3. [Solution 3] (if applicable)
   - Pros: [benefits]
   - Cons: [drawbacks]
```

## Optional Fields

### Priority / Severity
How urgent is this fix?

- **Critical**: Production down, data loss, security breach
- **High**: Major feature broken, significant user impact
- **Medium**: Feature degraded, workaround exists
- **Low**: Minor issue, cosmetic, edge case

### Parent Epic/Story
Link to related feature work if applicable.

### Root Cause (if known)
What caused this bug?

### Regression
Is this a regression? When did it start?

### Screenshots / Logs
Visual evidence or error logs.

## Template Output

```
Summary: [Title]

Priority: [Critical/High/Medium/Low]

Parent: [Epic/Story key or "None"]

---

## Problem

**What's happening:**
[Observable behavior]

**Expected behavior:**
[What should happen]

**Impact:**
[Who/what is affected]

## Reproduction

**Steps:**
1. [Step 1]
2. [Step 2]
3. [Step 3]
4. Observe: [result]

**Environment:**
- [Relevant environment details]

## Solutions

1. **[Solution 1 name]**
   - Approach: [description]
   - Pros: [benefits]
   - Cons: [drawbacks]

2. **[Solution 2 name]**
   - Approach: [description]
   - Pros: [benefits]
   - Cons: [drawbacks]

---

## Root Cause (if known)

[Explanation of why this is happening]

## Additional Context

- Regression: [Yes/No - when did it start]
- Related tickets: [links]
- Screenshots/Logs: [attached or linked]
```

## Notes

- Solutions section is key - don't just report, propose fixes
- Include pros/cons to help prioritization decisions
- Reproduction steps must be specific and testable
- Impact statement helps with prioritization
- If root cause is unknown, say so - that's valuable info
- Link to related tickets to prevent duplicate work
