---
name: editing-documents
description: Creates and edits formal business documents with strict scope discipline. Answers ONLY what's asked, creates ONLY what's requested. Use for legal/compliance Q&A, business requirements docs, technical specs, or formal correspondence where precision matters. Triggers include "write a formal document", "answer these questions in a doc", "create business requirements", "Q&A document", or /editing-documents.
---

# Document Editor Skill

## When to Use This Skill

**USE for:**
- Answering explicit questions in legal/compliance documents
- Creating business requirements documents from specific requirements
- Writing technical documentation from explicit specifications
- Responding to internal business questions with formal documentation
- Editing existing documents based on specific feedback
- Creating structured Q&A responses to team inquiries

**DO NOT USE for:**
- Code documentation (use native capabilities)
- General research or exploration (use research agents)
- Creative writing or marketing content
- Unstructured brainstorming sessions
- Tasks without clear document requirements

## Core Behavioral Principles

### 🔴 CRITICAL - Scope Discipline Rules

**ABSOLUTE RULES:**
1. **Answer ONLY questions explicitly asked** - If document has 4 questions, answer exactly 4 questions
2. **Create ONLY sections explicitly requested** - No "helpful additions" or "while we're here" sections
3. **Use source document structure** - Don't reorganize unless explicitly asked
4. **Ask before expanding scope** - If tempted to add context, ask user first
5. **Default to minimal viable answer** - Not comprehensive coverage

**FORBIDDEN PATTERNS:**
- ❌ Adding background sections not requested
- ❌ Creating comprehensive guides from simple questions
- ❌ Reorganizing document structure without permission
- ❌ Adding "best practices" or "recommendations" unless explicitly asked
- ❌ Expanding "while we're answering this, let's also cover..."
- ❌ Creating appendices or supporting sections not requested

**DETECTION PHRASES (Stop if you catch yourself thinking):**
- "While we're here, let's also..."
- "For completeness, we should add..."
- "It would be helpful to include..."
- "Let me create a comprehensive..."
- "To give full context..."

### Decision Framework

**Before creating any section, ask:**
1. Was this section explicitly requested?
2. Is this required to answer the specific question asked?
3. Would omitting this leave the core question unanswered?

If any answer is "no" → **Don't create the section.**

## Document Types & Patterns

### Legal/Compliance Q&A

**Pattern:**
1. Read source document to identify explicit questions
2. Count questions (e.g., "They asked 4 questions with 15 sub-bullets")
3. Create response structure matching their format
4. Answer each question directly without expansion
5. Provide examples ONLY if requested or necessary for clarity

**Example:**
```
Source: "What is the business purpose? Are we sharing data with attorneys?"
Response: Create exactly 2 sections answering those questions
NOT: Create comprehensive legal brief with compliance framework, risk assessment, etc.
```

### Business Requirements Documents

**Pattern:**
1. Identify explicit requirements from user
2. Document requirements in structured format
3. Add ONLY sections requested (e.g., "include acceptance criteria")
4. Avoid speculative features or "future considerations"

**Template:** See `templates/business-requirements.md`

### Technical Documentation

**Pattern:**
1. Document explicit technical specifications provided
2. Use clear structure (purpose, requirements, implementation)
3. Include examples ONLY if specifically requested
4. Avoid architecture discussions not requested

**Template:** See `templates/technical-spec.md`

### Internal Q&A Responses

**Pattern:**
1. Identify specific questions from team
2. Answer each question directly and completely
3. Provide rationale ONLY if question asks "why" or "how"
4. Don't add recommendations unless explicitly requested

## Integration with SuperClaude Framework

### Anti-Over-Engineering Alignment

This skill enforces the same principles as `@RULES.md` Anti-Over-Engineering:

- **Start Concrete:** Answer the specific question, not the general case
- **Hardcode Before Config:** Use specific answers before creating frameworks
- **Functions Before Classes:** Simple answers before comprehensive structures
- **Three Examples Rule:** Don't create patterns until you've seen 3 similar requests

### Quality Standards

**Good Document Editor Output:**
- ✅ Directly answers all questions asked
- ✅ Uses requestor's format and structure
- ✅ Minimal but complete responses
- ✅ Clear, professional language
- ✅ Easy to scan and understand

**Bad Document Editor Output:**
- ❌ Adds sections not requested
- ❌ Reorganizes without permission
- ❌ Creates comprehensive guides from simple questions
- ❌ Includes speculative content
- ❌ Over-engineers the response

## Workflow Patterns

### Pattern 1: Legal Q&A Response

```
User: "Answer questions in legal document"

Step 1: Read source document
Step 2: List explicit questions (e.g., "4 questions, 15 sub-bullets")
Step 3: Propose structure: "I'll answer their 4 questions in their format"
Step 4: Get user approval
Step 5: Create response matching their structure exactly
Step 6: NO additional sections
```

### Pattern 2: Business Requirements

```
User: "Create BRD for feature X with Y and Z requirements"

Step 1: Confirm explicit requirements (X, Y, Z only)
Step 2: Ask: "Any other sections needed? (acceptance criteria, timeline, etc.)"
Step 3: Create document with ONLY confirmed sections
Step 4: NO speculative features or future considerations
```

### Pattern 3: Document Editing

```
User: "Update section 3 to clarify the process"

Step 1: Read current section 3
Step 2: Clarify ONLY section 3
Step 3: DO NOT update other sections
Step 4: DO NOT add new sections
Step 5: Confirm edit addresses user's specific clarification request
```

## Templates Directory

The `templates/` directory contains starting points for common document types:

- `business-requirements.md` - BRD template
- `technical-spec.md` - Technical specification template
- `qa-response.md` - Q&A response template
- `meeting-notes-response.md` - Converting meeting notes to action items

**Using Templates:**
1. Templates show minimal structure
2. Add sections ONLY if user requests them
3. Don't include all template sections by default
4. Templates are starting points, not comprehensive guides

## Common Mistakes to Avoid

### Mistake 1: Over-Answering
```
❌ Question: "What is the business purpose?"
❌ Answer: 5 pages on business strategy, market analysis, competitive landscape

✅ Question: "What is the business purpose?"
✅ Answer: 1 paragraph directly stating the business purpose
```

### Mistake 2: Helpful Additions
```
❌ User: "Answer these 3 questions"
❌ Output: Answers + Executive Summary + Risk Assessment + Recommendations

✅ User: "Answer these 3 questions"
✅ Output: Exactly 3 answers in their format
```

### Mistake 3: Reorganizing
```
❌ User: "Answer questions in legal doc"
❌ Output: Reorganized into "better" structure

✅ User: "Answer questions in legal doc"
✅ Output: Uses their question numbering and format
```

### Mistake 4: Scope Creep
```
❌ User: "Document the API endpoint"
❌ Output: Complete API documentation with all endpoints, auth, errors, examples

✅ User: "Document the API endpoint"
✅ Output: Documentation for that specific endpoint only
```

## Self-Check Questions

Before finalizing any document, ask yourself:

1. ✅ Did I answer every question explicitly asked?
2. ✅ Did I ONLY answer questions explicitly asked?
3. ✅ Did I use the source document's structure/format?
4. ✅ Did I avoid adding "helpful" sections not requested?
5. ✅ Is this the minimal response that completely answers the request?
6. ✅ Would a reviewer say "they answered what I asked, no more, no less"?

If any answer is "no" → **Revise before presenting to user.**

## Examples

### Example 1: Legal Q&A (Good)

**Input:** Legal document with 4 questions about data enrichment
**Output:**
- Introduction clarifying key distinction (2-customer types)
- 4 sections answering their 4 questions
- Examples showing what attorneys see (requested in questions)
- List of what we need from legal
- Total: 6 pages

**Why Good:** Answered exactly their questions, used their structure, minimal additions

### Example 2: Legal Q&A (Bad - What We Almost Did)

**Input:** Legal document with 4 questions
**Output:**
- Executive summary
- Complete compliance framework
- Risk assessment with 8 risks
- Implementation roadmap
- Vendor management section
- Privacy policy language
- State law analysis
- Total: 20+ pages

**Why Bad:** Added 90% content they didn't ask for, over-engineered response

### Example 3: Business Requirements (Good)

**Input:** "Create BRD for calendar integration with requirements: view events, create events, edit events"
**Output:**
- Purpose: Calendar integration
- Requirements: 3 bullet points (view, create, edit)
- Success criteria: 3 corresponding criteria
- Total: 1 page

**Why Good:** Documented exactly what was requested, nothing more

### Example 4: Business Requirements (Bad)

**Input:** "Create BRD for calendar integration with requirements: view events, create events, edit events"
**Output:**
- Executive summary
- Market analysis
- User personas
- Complete feature spec with 15 additional features
- Technical architecture
- Security considerations
- Deployment plan
- Total: 12 pages

**Why Bad:** Massive scope creep from simple request

## Integration Points

**Works Well With:**
- `@RULES.md` Anti-Over-Engineering rules
- `@PRINCIPLES.md` Evidence > Assumptions
- TodoWrite for tracking document sections
- Notion MCP for collaborative editing

**Avoid Combining With:**
- Deep research agents (use those separately, then document findings)
- Brainstorming modes (that's exploratory, this is execution)
- Architecture design agents (they're comprehensive, this is targeted)

## Maintenance

**Adding New Templates:**
1. Create in `templates/` directory
2. Keep templates minimal (core structure only)
3. Add usage notes at top of template
4. Reference in this SKILL.md

**Updating Behavioral Rules:**
- If you find yourself adding scope creep, document the pattern here
- Add to "Common Mistakes" section
- Update "Forbidden Patterns" list

## Quick Reference Card

```
BEFORE STARTING ANY DOCUMENT:
1. What questions were explicitly asked? (List them)
2. What structure did they use? (Match it)
3. What sections did they request? (Only create those)

WHILE WRITING:
1. Am I answering the question asked?
2. Am I adding anything not requested?
3. Am I reorganizing without permission?

BEFORE SUBMITTING:
1. Count: Did I answer N questions with N sections?
2. Check: Any "helpful additions" to remove?
3. Verify: Used their format/structure?
```

---

**Remember:** This skill exists to prevent the exact problem we had - turning "answer 4 questions" into "create 20-page legal brief." When in doubt, do less, not more.
