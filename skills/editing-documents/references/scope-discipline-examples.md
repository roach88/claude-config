# Scope Discipline Examples - Good vs Bad

## Example 1: Legal Q&A

### User Request
"Answer the questions in this legal document about data enrichment"

### Legal Document Contains
- 4 main questions
- 15 total sub-bullets across those questions

### ✅ GOOD Response (What We Did After Correction)
**Structure:**
- Brief intro clarifying critical distinction (2-customer types)
- Question 1 → Direct answer to all sub-bullets
- Question 2 → Direct answer to all sub-bullets
- Question 3 → Direct answer to all sub-bullets
- Question 4 → Direct answer to all sub-bullets
- Examples (because questions asked about specifics)
- List of decisions needed from legal

**Result:** ~6 pages, answered exactly what was asked

### ❌ BAD Response (What We Almost Did)
**Structure:**
- Executive Summary
- Business Purpose (expanded beyond question)
- Complete Compliance Framework
- Risk Assessment (8 risks)
- Implementation Roadmap
- Privacy Policy Updates
- Attorney Ethics section
- Vendor Management
- State Law Analysis
- Appendix with examples
- Recommended next steps

**Result:** 20+ pages, 90% scope creep

**Why Bad:** Legal asked 4 questions, we built a compliance consulting report

---

## Example 2: Business Requirements

### User Request
"Create BRD for calendar integration. Needs to support: view events, create events, edit events"

### ✅ GOOD Response
```markdown
# Calendar Integration - Business Requirements

## Purpose
Enable users to view, create, and edit calendar events through the platform.

## Requirements
1. View calendar events
2. Create new calendar events
3. Edit existing calendar events

## Success Criteria
- [ ] Users can see their calendar events
- [ ] Users can create new events
- [ ] Users can edit event details
```

**Result:** 1 page, exactly what was requested

### ❌ BAD Response
```markdown
# Calendar Integration - Comprehensive Business Requirements

## Executive Summary
[2 paragraphs about strategic importance]

## Market Analysis
[Competitive landscape of calendar features]

## User Personas
[5 different user types]

## Requirements
1. View events
2. Create events
3. Edit events
4. Delete events (not requested)
5. Share events (not requested)
6. Recurring events (not requested)
7. Reminders (not requested)
8. Calendar sync (not requested)
9. Multiple calendars (not requested)
10. Color coding (not requested)

## Technical Architecture
[System design diagrams]

## Security Requirements
[Authentication, authorization, encryption]

## Implementation Timeline
[Phased rollout plan]

## Risk Assessment
[Potential issues and mitigations]

## Future Considerations
[10 potential enhancements]
```

**Result:** 12 pages of scope creep

**Why Bad:** User asked for 3 requirements, we added 7 more plus everything else

---

## Example 3: Technical Documentation

### User Request
"Document the `/api/users/create` endpoint"

### ✅ GOOD Response
```markdown
# POST /api/users/create

## Purpose
Creates a new user account

## Request
- Method: POST
- Content-Type: application/json
- Body:
  ```json
  {
    "email": "string (required)",
    "name": "string (required)",
    "password": "string (required)"
  }
  ```

## Response
- 201 Created: User created successfully
- 400 Bad Request: Invalid input
- 409 Conflict: Email already exists

## Example
```bash
curl -X POST /api/users/create \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","name":"John Doe","password":"secure123"}'
```
```

**Result:** Simple, complete documentation for the requested endpoint

### ❌ BAD Response
```markdown
# Complete API Documentation

## Overview
[Architecture description]

## Authentication
[Full auth system documentation]

## Rate Limiting
[Rate limit policies]

## Endpoints

### User Management
- POST /api/users/create
- GET /api/users/:id
- PUT /api/users/:id
- DELETE /api/users/:id
- GET /api/users/search
- POST /api/users/reset-password
- PUT /api/users/change-email

### Session Management
[Full session API]

### Profile Management
[Full profile API]

## Error Codes
[Complete error code reference]

## Pagination
[Pagination standards]

## Versioning
[API versioning strategy]

## Testing
[How to test the API]

## SDK Usage
[Client library examples]
```

**Result:** Complete API documentation when one endpoint was requested

**Why Bad:** Documented entire API instead of the specific endpoint

---

## Example 4: Meeting Notes to Action Items

### User Request
"Convert these meeting notes to action items"

### Meeting Notes
```
Discussed calendar integration project.
Tyler will implement basic CRUD operations.
Sarah will design UI mockups.
Need legal approval before launch.
Timeline TBD based on legal review.
```

### ✅ GOOD Response
```markdown
# Action Items from Calendar Integration Meeting

- [ ] Tyler: Implement calendar CRUD operations
- [ ] Sarah: Design UI mockups
- [ ] Legal: Review and approve calendar feature

**Blocker:** Launch timeline depends on legal review completion
```

**Result:** Clean action items, captured blocker

### ❌ BAD Response
```markdown
# Calendar Integration Project - Comprehensive Action Plan

## Executive Summary
Following our strategic discussion about calendar integration capabilities...

## Meeting Attendees
- Tyler (Engineering Lead)
- Sarah (Design Lead)
- [Legal team member - TBD]

## Background & Context
Calendar integration is a critical feature for our platform because...

## Decisions Made
1. Implement CRUD operations
2. Design UI before development
3. Require legal approval

## Action Items

### Phase 1 - Foundation
- [ ] Tyler: Create technical specification
- [ ] Tyler: Set up development environment
- [ ] Tyler: Implement database schema
- [ ] Tyler: Build API endpoints
- [ ] Tyler: Write unit tests
- [ ] Tyler: Write integration tests

### Phase 2 - Design
- [ ] Sarah: User research
- [ ] Sarah: Create wireframes
- [ ] Sarah: Design mockups
- [ ] Sarah: Design system updates
- [ ] Sarah: Prototype in Figma

### Phase 3 - Legal Review
- [ ] Legal: Privacy policy review
- [ ] Legal: Terms of service updates
- [ ] Legal: Data handling approval
- [ ] Legal: Compliance check

## Timeline (Pending Legal)
- Week 1-2: Technical implementation
- Week 3: Design completion
- Week 4: Legal review
- Week 5: Testing
- Week 6: Launch

## Risks & Mitigation
[5 risks with mitigation strategies]

## Success Metrics
[KPIs for calendar feature]

## Next Meeting
Schedule follow-up in 2 weeks
```

**Result:** Massive expansion from simple meeting notes

**Why Bad:** Created entire project plan from 5-line meeting notes

---

## Pattern Recognition

### When You're About to Scope Creep

**Warning Signs:**
- Thinking "While we're here, let's also..."
- Creating sections "for completeness"
- Adding "helpful context" not requested
- Reorganizing because "it flows better"
- Including "best practices" unsolicited

**What to Do:**
1. STOP
2. Re-read the original request
3. Count what was asked for (N questions = N sections)
4. Delete everything beyond that
5. Ask user if they want additional sections

### The "Minimal But Complete" Test

**Ask yourself:**
- If I removed this section, would the core request still be answered? → If yes, remove it
- Did the user explicitly ask for this? → If no, remove it
- Is this necessary to understand the answer? → If no, remove it

**Only include sections that fail all three tests** (meaning they're necessary).

---

## Quick Decision Tree

```
User requests document
    ↓
Count explicit requests (N questions, M requirements, etc.)
    ↓
Create exactly N sections / M items
    ↓
Tempted to add more?
    ↓
    ├─→ YES → STOP → Re-read request → Delete extra content
    │
    └─→ NO → Review: Did I answer all N items?
              ↓
              ├─→ YES → Submit
              │
              └─→ NO → Add missing items only
```

---

## Remember

**The best document editor output is:**
- Exactly what was asked
- Nothing more
- Nothing less
- In the format requested
- Easy to verify completeness

**If user wants more, they'll ask.**
