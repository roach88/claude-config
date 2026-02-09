---
name: reviewing-with-multiple-models
description: Reviews code using Claude, Codex CLI, and Gemini CLI to triangulate perspectives and catch blind spots. Supports code, architecture, security, and completeness review types. Use after completing work, before major decisions, or for pre-commit checks. Triggers include "review this work", "multi-model review", "get perspectives", "review board", or /reviewing-with-multiple-models.
---

# Review Board

A multi-model review system that triangulates perspectives from Claude, Codex, and Gemini to catch blind spots and improve code quality.

## Philosophy

Different models have different blind spots and strengths. The value isn't "more reviewers = better"—it's that triangulation surfaces issues no single model would catch. Claude orchestrates and synthesizes, ensuring genuine engagement rather than delegation.

## Workflow Overview

```
┌─────────────────────────────────────────────────────┐
│  Phase 1: Claude First-Pass                         │
│  - Analyze scope from user request                  │
│  - Perform independent review                       │
│  - Frame context and questions for other models     │
└─────────────────────┬───────────────────────────────┘
                      │
        ┌─────────────┴─────────────┐
        ▼                           ▼
┌───────────────────┐     ┌───────────────────┐
│  Phase 2a: Codex  │     │  Phase 2b: Gemini │
│  (via clink)      │     │  (via clink)      │
└─────────┬─────────┘     └─────────┬─────────┘
          │                         │
          └───────────┬─────────────┘
                      ▼
┌─────────────────────────────────────────────────────┐
│  Phase 3: Synthesis & Disagreement Resolution       │
│  - Identify consensus points                        │
│  - Surface disagreements                            │
│  - Up to 3 rounds of follow-up on conflicts         │
│  - Form final recommendations                       │
└─────────────────────┬───────────────────────────────┘
                      ▼
┌─────────────────────────────────────────────────────┐
│  Phase 4: Structured Report                         │
│  - Abstract (executive summary)                     │
│  - Topic sections with conversation + decisions     │
│  - Open questions requiring human input             │
└─────────────────────────────────────────────────────┘
```

## Review Types

| Type | Focus | When to Use |
|------|-------|-------------|
| `code` | Quality, patterns, bugs, edge cases | After implementing features |
| `architecture` | Design decisions, structure, trade-offs | Before major decisions |
| `security` | Vulnerabilities, attack vectors, data handling | Security-sensitive code |
| `completeness` | Missing pieces, edge cases, test coverage | Pre-commit/PR check |

Auto-detect type from context when not specified. Default to `code` for recent changes, `completeness` for "did we miss anything" requests.

## Phase 1: Claude First-Pass

### Scope Detection

Interpret natural language requests to determine review scope:

- "review this last piece of work" → Recent git changes (staged + unstaged)
- "review the authentication module" → Specific files/directories
- "review the entire codebase" → Full codebase analysis
- "review our approach to X" → Architecture/decision review

### Context Gathering

1. **Check for codebase-journal**: If `.claude/journal.md` exists, read it first for context
2. **Gather relevant files**: Based on scope, collect files to review
3. **Understand recent changes**: Use `git diff` and `git log` as appropriate

### Independent Analysis

Perform a genuine first-pass review covering:

- **For code reviews**: Quality, patterns, potential bugs, edge cases
- **For architecture**: Design coherence, trade-offs, alternatives
- **For security**: OWASP top 10, input validation, auth/authz
- **For completeness**: Missing tests, error handling, documentation

### Frame Questions for Other Models

Prepare context and specific questions for Codex and Gemini:

```markdown
## Context
[Brief summary of what's being reviewed]
[Key decisions made and why]
[Specific concerns or areas to scrutinize]

## Review Request
Type: [code|architecture|security|completeness]

Please review with focus on:
1. [Specific question or concern]
2. [Another area of focus]
3. [Any blind spots in my analysis]

## Files Under Review
[List of files with brief descriptions]
```

## Phase 2: External Model Consultation

### Lightweight File-Reference Pattern (Critical)

**Do NOT embed file contents in prompts.** Instead:
1. Pass brief instructions describing what to review
2. Include absolute file paths - let each CLI read files directly
3. This reduces token cost from ~5k-20k to ~200-500 per call

### CLI Trust Configuration (Required First Step)

Before invoking CLIs, ensure the target directory is trusted by both. Run the helper script:

```bash
python3 ~/.claude/skills/review-board/scripts/ensure_trust.py /path/to/project
```

This script:
- Adds the directory to Codex's `~/.codex/config.toml` trusted projects
- Adds the directory to Gemini's `~/.gemini/trustedFolders.json`
- Skips if already trusted (idempotent)

**Why trust configuration matters**: Without trust, CLIs either fail or require `--yolo` flags that bypass all safety checks. Trust configuration allows file access while maintaining other safety guardrails.

### Invocation via Bash

Call CLIs directly using Bash tool:

**Codex:**
```bash
codex exec \
  --json \
  "Review the architecture at /path/to/architecture.md for: 1) version pinning, 2) sensor extensibility. Read the file directly."
```

**Gemini:**
```bash
gemini \
  "Review the architecture at /path/to/architecture.md for: 1) version pinning, 2) sensor extensibility. Read the file directly."
```

### Prompt Pattern

Keep prompts brief (~100-200 words):
- State what files to read (absolute paths)
- List specific concerns to evaluate
- Ask for actionable feedback

Example:
```
Review authentication module for security readiness.

Files to read:
- src/auth/middleware.ts
- src/auth/session.ts
- docs/architecture.md

Focus on:
1. Version pinning - are dependency versions specified?
2. Extensibility - how would someone add a new auth provider?
3. Any gaps that could block implementation?

Provide specific, actionable feedback.
```

### Model Strengths (Informational)

- **Codex**: Often strong on implementation patterns, API usage, practical coding
- **Gemini**: Often strong on architectural thinking, alternative approaches
- **Claude**: Strong on security implications, edge cases, synthesis

These are tendencies, not rules—all models can surprise.

## Phase 3: Synthesis & Disagreement Resolution

### Identify Patterns

After receiving responses, categorize findings:

1. **Consensus**: All models agree (high confidence)
2. **Unique insights**: Only one model caught this (investigate further)
3. **Disagreements**: Models conflict (requires resolution)

### Disagreement Resolution Protocol

When models disagree:

1. **Round 1**: Ask each model to respond to the other's concern
   ```
   "Codex raised concern X. Gemini disagrees because Y.
    Please address this specific disagreement."
   ```

2. **Round 2**: If unresolved, ask for concrete evidence
   ```
   "Can you point to specific code/patterns that support your position?"
   ```

3. **Round 3**: If still unresolved, ask each model to steelman the opposing view
   ```
   "Please explain why the other perspective might be correct."
   ```

4. **Final**: If disagreement persists after 3 rounds, present both views with Claude's assessment of which is more likely correct and why.

### Synthesis Guidelines

- Weight consensus heavily
- Unique insights deserve investigation, not dismissal
- Persistent disagreements often indicate genuine trade-offs
- Claude's role is honest assessment, not forced agreement

## Phase 4: Report Generation

Generate a structured report following the template in `references/report_template.md`:

### Report Structure

```markdown
# Review Board Report
**Date**: [timestamp]
**Scope**: [what was reviewed]
**Type**: [code|architecture|security|completeness]
**Models**: Claude, Codex, Gemini

## Abstract
[2-3 paragraph executive summary]
- Key findings
- Critical issues (if any)
- Overall assessment

## Findings by Topic

### [Topic 1: e.g., "Error Handling"]

**Consensus**: [What all models agreed on]

**Discussion**:
> **Claude**: [perspective]
> **Codex**: [perspective]
> **Gemini**: [perspective]

**Resolution**: [Final recommendation or open question]

### [Topic 2: e.g., "Authentication Flow"]
[Same structure...]

## Action Items

### Immediate (Critical)
- [ ] [Issue requiring immediate attention]

### Recommended
- [ ] [Improvement suggestion]

### Consider
- [ ] [Optional enhancement]

## Unresolved Disagreements

### [Disagreement Topic]
**Codex position**: [view]
**Gemini position**: [view]
**Claude assessment**: [which seems more correct and why]
**Recommendation**: [how to proceed / what human input is needed]

## Appendix: Raw Responses
<details>
<summary>Full model responses (click to expand)</summary>

### Claude First-Pass
[full response]

### Codex Response
[full response]

### Gemini Response
[full response]

### Follow-up Exchanges
[any disagreement resolution dialogue]
</details>
```

## Integration with Codebase Journal

When `.claude/journal.md` exists in the repository:

1. **Before review**: Read journal for context on decisions, patterns, known issues
2. **After review**: Suggest journal updates for new decisions or learnings
3. **Report**: Reference relevant journal entries in findings

## Usage Examples

### After completing a feature
```
User: "Review this last piece of work we did on the payment flow"
→ Auto-detect: code review, recent git changes
→ Focus: payment-related files, integration points
```

### Before a major decision
```
User: "Get perspectives on our caching strategy before we implement it"
→ Auto-detect: architecture review
→ Focus: proposed approach, alternatives, trade-offs
```

### Security check
```
User: "Security review the auth module"
→ Type: security
→ Focus: OWASP, auth flows, session handling, input validation
```

### Pre-commit sanity check
```
User: "Did we miss anything before we ship this?"
→ Auto-detect: completeness review
→ Focus: edge cases, error handling, tests, documentation
```

## Error Handling

- If clink fails to reach a model, note it in the report and proceed with available perspectives
- If a model returns an unhelpful response, attempt one retry with rephrased context
- Always produce a report even if only partial perspectives are available
