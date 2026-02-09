# Transformation Examples

Real-world examples of converting unstructured input into Jira tickets.

---

## Example 1: Slack Thread → Story

### Input (Slack Thread)

```
Sarah: hey team, we've been getting complaints about users not being able to
change their subscription tier without calling support

Mike: yeah I saw that. they have to call in, we manually update it, then
send them a confirmation email

Sarah: can we make this self-service? seems like low-hanging fruit

Mike: should be doable. we'd need to add the UI, update the API, handle
prorations... probably touch billing too

Sarah: what about downgrades? any issues there?

Mike: good question - need to figure out what happens to their data/features
when they downgrade. also timing - do we prorate or wait until next billing cycle?

Sarah: let's scope this out. can someone write up a ticket?
```

### Extraction

**Core Need:** Users need self-service subscription tier changes
**Current State:** Manual process requiring support call
**Scope:** UI + API + billing + data handling
**Open Questions:** Downgrade handling, proration timing
**Affected Areas:** Frontend, backend API, billing system

### Output (Story)

```
Summary: Allow users to change subscription tier self-service

Parent Epic: [Ask user]

---

## What / Benefit

**What does the user need?**
Users need to upgrade or downgrade their subscription tier without contacting
support.

**What benefit does this provide?**
- Reduces support ticket volume for tier changes
- Improves user experience with immediate self-service
- Faster revenue capture for upgrades

## Current State

**What does the user do today?**
Users must call support to request a tier change. Support manually updates
the subscription and sends a confirmation email.

**What is the expectation?**
Users can change their tier through the account settings UI with immediate
effect.

## Steps

1. User navigates to Account Settings > Subscription
2. User views current tier and available tiers
3. User selects new tier (upgrade or downgrade)
4. System displays price difference and effective date
5. User confirms the change
6. System processes tier change and updates billing
7. User receives confirmation email

## Questions

- [ ] How do we handle prorations? Immediate or next billing cycle?
- [ ] What happens to features/data when user downgrades?
- [ ] Should we require re-authentication for tier changes?
- [ ] Do we need approval workflow for enterprise downgrades?
- [ ] What's the grace period (if any) to undo a change?

## Affected Areas

- Frontend: Account settings, subscription management UI
- Backend: Subscription API, tier change service
- Billing: Proration logic, invoice generation
- Email: Confirmation templates
- Database: subscription_changes audit table

---

## Acceptance Criteria

- [ ] User can view available tiers from account settings
- [ ] User can upgrade tier with immediate effect
- [ ] User can downgrade tier (timing per product decision)
- [ ] Price difference is clearly displayed before confirmation
- [ ] Confirmation email is sent after successful change
- [ ] Audit log captures all tier changes
```

---

## Example 2: Call Notes → Epic + Stories

### Input (Call Notes)

```
Call: Product sync - NPO subscription features
Date: Jan 10

Discussed:
- NPO (non-profit) customers need different subscription tiers
- Current system only supports standard tiers
- Need: ability to create NPO-specific pricing
- Need: NPO verification workflow (confirm 501c3 status)
- Need: self-service upgrade/downgrade for NPO customers
- Timeline: Q1 goal, need to start sprint 3

Action items:
- Design NPO tier structure
- Build verification workflow
- Add self-service for NPO (reuse work from main self-service?)

Open:
- Who verifies NPO status? Manual or automated?
- Do NPO tiers have same features, just different pricing?
```

### Extraction

**Scope:** Multi-sprint feature = Epic
**Child Stories:** NPO tiers, verification workflow, self-service
**Timeline:** Q1, starting sprint 3
**Open Questions:** Verification process, feature parity

### Output (Epic)

```
Summary: NPO: Self-service multi-tiered subscription

Labels: NPO, Q1-goals, subscriptions

Parent Initiative: [Ask user - likely a broader NPO support initiative]

Due Date: End of Q1 [specific date TBD]

Description:
Enable non-profit organizations to access NPO-specific subscription tiers
with self-service management capabilities.
```

### Output (Story 1 - under Epic)

```
Summary: Define and implement NPO subscription tiers

Parent Epic: [NPO Epic key]

---

## What / Benefit

**What does the user need?**
NPO customers need access to subscription tiers with non-profit pricing.

**What benefit does this provide?**
- Enables T&W to serve non-profit market segment
- Provides appropriate pricing for budget-constrained organizations
- Opens new revenue stream

## Steps

1. Admin configures NPO tier structure in system
2. NPO tier pricing is set (different from standard)
3. NPO tiers appear only for verified NPO accounts
4. NPO users can select from NPO-specific tiers

## Questions

- [ ] Do NPO tiers have same features as standard, just different pricing?
- [ ] How many NPO tiers? (Basic, Pro, Enterprise?)
- [ ] What's the pricing structure for each tier?
- [ ] Can NPO accounts ever access standard tiers?

## Affected Areas

- Database: New tier type, NPO pricing tables
- Backend: Tier eligibility service
- Admin: Tier configuration UI
```

### Output (Story 2 - under Epic)

```
Summary: Implement NPO verification workflow

Parent Epic: [NPO Epic key]

---

## What / Benefit

**What does the user need?**
System needs to verify an organization's non-profit status before granting
NPO pricing.

**What benefit does this provide?**
- Prevents abuse of NPO pricing
- Ensures compliance with NPO discount policies
- Creates audit trail for NPO status

## Steps

1. User indicates organization is a non-profit
2. User uploads 501(c)(3) documentation
3. System routes to verification queue
4. Verifier reviews and approves/rejects
5. User is notified of verification result
6. Approved users gain access to NPO tiers

## Questions

- [ ] Manual verification or automated (API to IRS database)?
- [ ] What documentation is required? Just 501(c)(3) letter?
- [ ] Who does manual verification? Support team?
- [ ] What's the SLA for verification turnaround?
- [ ] How do we handle verification expiration/renewal?

## Affected Areas

- Frontend: Document upload, status display
- Backend: Verification queue, status service
- Admin: Verification review UI
- Storage: Secure document storage
- Teams: Support (if manual verification)
```

---

## Example 3: Bug Report → Bug Ticket

### Input (Bug Report)

```
User reported: "I tried to export my estate plan as PDF but it just spins
forever. Tried 3 times, same thing. Works fine for my other documents."

From support:
- User: john@example.com
- Account type: Pro
- Document: Estate plan created Dec 2024
- Browser: Chrome 120 on Mac
- Other PDFs work, just this one document hangs
- Document has 47 pages, might be size related?
- No error message, just infinite spinner
```

### Extraction

**Problem:** PDF export hangs for specific document
**Scope:** Single document, possibly size-related
**Reproduction:** Specific user/document
**Theories:** Size issue, document corruption, timeout

### Output (Bug)

```
Summary: PDF Export: Infinite spinner on large estate plan document

Priority: Medium

Parent: None

---

## Problem

**What's happening:**
PDF export shows infinite loading spinner for a specific estate plan document.
No error message displayed, export never completes.

**Expected behavior:**
PDF export should either complete successfully or show an error message with
guidance.

**Impact:**
- Affected user: john@example.com (Pro account)
- Blocking user from exporting their estate plan
- Other documents export successfully for this user

## Reproduction

**Steps:**
1. Log in as john@example.com (or use test account with similar doc)
2. Open estate plan document (created Dec 2024)
3. Click Export > PDF
4. Observe: Spinner appears and never resolves

**Environment:**
- Browser: Chrome 120 on macOS
- Account type: Pro
- Document size: 47 pages
- Document created: December 2024

## Solutions

1. **Add timeout with user-friendly error**
   - Approach: Set 60-second timeout, show "Export taking longer than expected"
     with retry option
   - Pros: Immediate UX improvement, doesn't require finding root cause
   - Cons: Doesn't fix underlying issue, large docs still fail

2. **Investigate and fix root cause**
   - Approach: Debug why this specific document hangs - check for malformed
     content, memory issues, or third-party service timeout
   - Pros: Actually fixes the problem
   - Cons: Requires investigation time, root cause unknown

3. **Implement chunked/async export for large documents**
   - Approach: For documents over N pages, use background job with email
     delivery of PDF
   - Pros: Handles large documents gracefully, scalable solution
   - Cons: More complex, changes UX flow, longer implementation

---

## Root Cause (if known)

Unknown - theories:
- Document size (47 pages) may exceed memory limits
- Possible malformed content in this specific document
- Third-party PDF service may be timing out

## Additional Context

- Regression: Unknown - need to check if this ever worked for this document
- Related tickets: [search for similar PDF export issues]
- Logs: [request logs from support ticket]
```

---

## Example 4: Verbal Description → Subtask

### Input (Verbal/Chat)

```
User: "I need to add the database migration for that subscription tier change
story we're working on. You know, the one where we're adding the NPO column."
```

### Clarification Questions

1. "What's the parent Story? Is it PROX-XXX?"
2. "What column specifically - subscription_tier or a new npo_verified flag?"
3. "Any existing migration patterns I should follow?"

### After Clarification

```
User: "Parent is PROX-456. We need to add a tier_type column to subscriptions
table - enum with 'standard' and 'npo'. Check the users migration from last
sprint for the enum pattern."
```

### Output (Subtask)

```
Summary: Add migration for tier_type column on subscriptions table

Parent: PROX-456

---

## Description

Add database migration to support NPO subscription tiers. New column
`tier_type` as enum ('standard', 'npo') on subscriptions table.

## References

- Pattern: See users table migration from sprint 12 for enum column pattern
- Schema: subscriptions table in db/schema.rb

## Related Tickets

- Blocked by: None
- Blocks: PROX-457 (Tier eligibility service needs this column)
- Related: PROX-456 (parent story)

## Notes

- Default value should be 'standard' for existing records
- Index on tier_type for query performance
- Backfill not needed - all existing subscriptions are standard
```

---

## Patterns to Notice

### From Slack Threads
- Look for the original problem statement
- Capture decisions already made in thread
- Extract open questions that were raised
- Note who mentioned what (for follow-up)

### From Call Notes
- Action items often become Stories or Subtasks
- Discussion topics reveal scope and questions
- Timeline mentions inform Epic structure
- "Open" or "TBD" items become Questions section

### From Bug Reports
- Support context is gold - include it
- User-reported steps need verification
- "Works for X but not Y" narrows scope
- Always include environment details

### From Verbal Input
- Ask for parent ticket immediately
- Reference existing patterns by name
- Keep scope tight - if it grows, promote to Story
