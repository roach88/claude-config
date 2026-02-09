# Document Editor Skill

**Purpose:** Strict scope discipline for business and technical documentation

## Quick Start

**Use this skill when:**
- Answering questions in legal/compliance documents
- Creating business requirements from specific inputs
- Writing technical specifications
- Responding to internal team questions with documentation

**Activation:**
```
@agent-document-editor "answer questions in this document"
@agent-document-editor "create BRD with requirements X, Y, Z"
```

## Core Principle

**Answer ONLY what's asked. Create ONLY what's requested.**

This skill exists to prevent scope creep - turning "answer 4 questions" into "create 20-page comprehensive guide."

## File Structure

```
document-editor/
├── SKILL.md                          # Complete skill specification
├── README.md                         # This file
├── templates/
│   ├── qa-response.md               # Minimal Q&A template
│   ├── business-requirements.md     # Minimal BRD template
│   └── technical-spec.md            # Minimal technical spec template
└── references/
    └── scope-discipline-examples.md # Good vs bad examples
```

## Key Behavioral Rules

1. **Count requests** - N questions = N sections
2. **Match structure** - Use their format, don't reorganize
3. **Ask before expanding** - If tempted to add content, ask first
4. **Minimal but complete** - Answer fully, but don't go beyond

## Common Use Cases

### Legal Q&A
```
Input: Document with 4 questions
Output: 4 sections answering those questions
NOT: Comprehensive legal brief with compliance framework
```

### Business Requirements
```
Input: "Create BRD with requirements A, B, C"
Output: Purpose + 3 requirements + success criteria
NOT: Executive summary + market analysis + 10 extra features
```

### Technical Specs
```
Input: "Document the /api/users endpoint"
Output: Endpoint documentation (request, response, example)
NOT: Complete API documentation for all endpoints
```

## Templates

All templates in `templates/` are **intentionally minimal**:
- Start with bare structure
- Add sections only if requested
- Include usage notes explaining what NOT to add

## Learning from Mistakes

See `references/scope-discipline-examples.md` for detailed good vs bad examples, including:
- The legal Q&A that went from 4 questions to 20 pages (and how we fixed it)
- BRD that expanded from 3 requirements to comprehensive project plan
- Meeting notes that became full project documentation

## Integration

Works with:
- `@RULES.md` Anti-Over-Engineering principles
- `@PRINCIPLES.md` Evidence > Assumptions
- Notion MCP for collaborative editing
- TodoWrite for section tracking

## Self-Check

Before submitting any document:
1. ✅ Did I answer every question asked?
2. ✅ Did I ONLY answer questions asked?
3. ✅ Did I use their format/structure?
4. ✅ Did I avoid "helpful additions"?

If all yes → submit. If any no → revise.

## Quick Reference

**FORBIDDEN:**
- ❌ "While we're here, let's also..."
- ❌ "For completeness..."
- ❌ "It would be helpful to include..."
- ❌ Adding background/context not requested
- ❌ Reorganizing without permission

**REQUIRED:**
- ✅ Answer all questions explicitly asked
- ✅ Use source document's structure
- ✅ Default to minimal viable response
- ✅ Ask before expanding scope

---

**Remember:** When in doubt, do less, not more. If user wants additional sections, they'll ask.
