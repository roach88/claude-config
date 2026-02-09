---
name: crafting-jira-tickets
description: Transforms unstructured input (Slack threads, call notes, documents, verbal descriptions) into well-structured Jira tickets. Supports Epic, Story, Subtask, and Bug ticket types with full hierarchy awareness. Creates tickets directly via Jira MCP after user approval, with markdown fallback. Triggers include "create a ticket", "write a Jira ticket", "turn this into a story", "file a bug", "create an epic", or /crafting-jira-tickets.
---

# Jira Ticket Crafter

## Overview

This skill transforms unstructured input into properly structured Jira tickets. It accepts various input formats (Slack threads, call notes, documents, verbal descriptions), extracts relevant details, identifies gaps through targeted questioning, and produces tickets matching established templates for Epics, Stories, Subtasks, and Bugs.

## When to Use This Skill

**USE for:**
- Converting Slack conversations into actionable tickets
- Structuring call notes or meeting notes into Jira issues
- Transforming verbal descriptions into well-formed tickets
- Creating any Jira ticket type: Epic, Story, Subtask, Bug
- Navigating ticket hierarchy (Initiative > Epic > Story > Subtask)

**DO NOT USE for:**
- Reading or searching existing Jira tickets (use Jira MCP directly)
- Bulk ticket operations or migrations
- Sprint planning or backlog grooming
- Jira administration or configuration

## Core Workflow

```
1. INTAKE
   Accept input in any format
   Detect ticket type (or ask if ambiguous)
   Identify target Jira project (always ask if not specified)

2. EXTRACTION
   Parse input for relevant details
   Map to template sections
   Identify gaps requiring clarification

3. INTERROGATION (Medium Depth)
   Ask clarifying questions for critical gaps
   Surface non-obvious unknowns
   Allow explicit section skips
   Go deeper only if user requests

4. DRAFT
   Present structured ticket for review
   All main fields: filled OR explicitly skipped
   Show in template format

5. APPROVAL
   Require explicit user confirmation
   "Ready to file?" - wait for yes

6. FILING
   PRIMARY: Create via Jira MCP
   FALLBACK: Generate markdown if Jira fails or user prefers
```

## Ticket Type Reference

### Hierarchy

```
Initiative (highest level - organizational)
    └── Epic (feature container)
        └── Story (user-facing work)
            └── Subtask (implementation detail)

Bug (standalone - can attach to Epic or Story)
```

### When to Use Each Type

| Type | Use When | Scope |
|------|----------|-------|
| **Epic** | Grouping related Stories under a feature | Multi-sprint, multiple Stories |
| **Story** | Describing user-facing value or capability | Single sprint, deliverable |
| **Subtask** | Breaking down Story implementation | Hours to days, single assignee |
| **Bug** | Reporting defects or unexpected behavior | Variable, problem-focused |

### Templates

Templates are in `templates/` directory:
- `epic.md` - Minimal: title, labels, hierarchy
- `story.md` - Comprehensive: what/benefit, steps, questions, affected areas
- `subtask.md` - Concise: description, pattern references, links
- `bug.md` - Diagnostic: problem description, solutions list

## Behavioral Rules

### Project Context (Required)

**Always ask which Jira project/board the user is working in.**

Do not assume a default project. Ask:
- "Which Jira project should this ticket go in?"
- "What's the project key? (e.g., PROX, CORE, PLATFORM)"

### Subtask Parent Linking (Required)

**Subtasks MUST have a parent Story.**

If user wants to create a subtask but no parent exists:
1. Note: "Subtasks require a parent Story"
2. Offer: "Would you like to create the parent Story first?"
3. Guide through Story creation, then Subtask

Do NOT allow orphan subtasks.

### Hierarchy Awareness

**Suggest appropriate placement based on scope.**

- If scope spans multiple sprints or Stories → suggest Epic
- If scope is user-facing value → suggest Story
- If scope is implementation detail → suggest Subtask
- If describing a defect → suggest Bug

When ambiguous, ask:
- "This seems like [type] scope. Does that match your intent?"

### Interrogation Depth

**Default: Medium depth**
- Ask clarifying questions for critical gaps
- Surface 2-3 non-obvious unknowns
- Don't overwhelm with 10 questions

**Go deeper when:**
- User explicitly requests more thorough discovery
- Ticket involves complex cross-team dependencies
- High-risk or high-visibility work

**Go lighter when:**
- User indicates urgency
- Simple, well-understood work
- User has already provided comprehensive input

### Definition of Done

**A ticket is ready when:**
1. All main fields for the type are either filled OR explicitly skipped
2. User has approved the draft
3. Explicit "yes" to file

### Jira Integration

**Primary path: Direct creation via Jira MCP**

After user approval:
1. Use `mcp__plugin_atlassian_atlassian__createJiraIssue` to create the ticket
2. Report success with ticket key and URL
3. Ask if user wants to add more tickets

**Fallback: Markdown output**

If Jira creation fails or user prefers:
1. Generate markdown file in current directory
2. Name: `[TYPE]-[brief-title].md`
3. Include all ticket content formatted for copy-paste

## Ticket Type Workflows

### Epic Creation

```
Input: Brief description of feature/initiative

Questions to ask:
- What is the title/summary?
- Which initiative does this belong under? (if any)
- What labels should apply?
- Target completion date?

Output: Minimal - just organizational container
```

### Story Creation

```
Input: User need, feature request, or requirement

Questions to ask:
- What does the user need to do? (the "what")
- What benefit does this provide? (the "why")
- What are the steps/scenarios?
- What questions need answers before implementation?
- What areas of the system are affected?

Output: Comprehensive discovery document
```

### Subtask Creation

```
Input: Implementation detail from parent Story

Questions to ask:
- What is the parent Story?
- What specific work needs done?
- Any patterns or existing code to reference?
- Related tickets to link?

Output: Concise execution checklist
```

### Bug Creation

```
Input: Problem report, error description, unexpected behavior

Questions to ask:
- What is the problem? (clear description)
- Steps to reproduce?
- Expected vs actual behavior?
- What are the potential solutions?

Output: Diagnostic with solution options
```

## Input Handling

### Slack Thread

When input is a Slack conversation:
1. Identify the core request/issue
2. Extract mentioned requirements or constraints
3. Note any decisions already made
4. Capture open questions from the thread

### Call Notes

When input is meeting/call notes:
1. Find action items and decisions
2. Identify the owner and stakeholders
3. Extract technical details mentioned
4. Note dependencies or blockers discussed

### Verbal/Chat Input

When user describes directly:
1. Listen for the core need
2. Ask clarifying questions in conversation
3. Summarize understanding before drafting

### Documents

When input is a document or research:
1. Extract requirements or specifications
2. Identify scope and constraints
3. Note technical approach if specified
4. Capture success criteria

## Quality Standards

### Good Ticket Output

- Clearly states the work to be done
- Appropriate detail level for ticket type
- All required fields addressed
- Follows template structure
- Ready for sprint planning

### Bad Ticket Output

- Vague or ambiguous description
- Missing critical context
- Wrong ticket type for scope
- Over-detailed for type (e.g., verbose Epic)
- Under-detailed for type (e.g., sparse Story)

## Examples

See `examples/transformations.md` for complete input-to-output examples:
- Slack thread → Story
- Call notes → Epic + Stories
- Bug report → Bug ticket
- Verbal description → Subtask

## Jira MCP Integration

### Creating Issues

```
Tool: mcp__plugin_atlassian_atlassian__createJiraIssue

Required parameters:
- cloudId: Atlassian cloud instance ID
- projectKey: Target project (e.g., "PROX")
- issueTypeName: "Epic", "Story", "Task", "Bug", "Subtask"
- summary: Ticket title

Optional parameters:
- description: Full ticket description (markdown supported)
- parent: Parent issue key (required for Subtasks)
- assignee_account_id: Assignee's Atlassian account ID
```

### Getting Project Info

```
Tool: mcp__plugin_atlassian_atlassian__getVisibleJiraProjects

Use to:
- List available projects for user
- Get project keys
- Verify project access
```

### Getting Issue Types

```
Tool: mcp__plugin_atlassian_atlassian__getJiraProjectIssueTypesMetadata

Use to:
- List available issue types in a project
- Get required fields for each type
- Understand project-specific configuration
```

## Self-Check Before Filing

Before presenting ticket to user:

1. Did I identify the correct ticket type?
2. Did I ask about the target project?
3. For Subtasks: Do I have a parent Story?
4. Are all main fields filled or explicitly skipped?
5. Is the detail level appropriate for the type?
6. Did I avoid adding unrequested sections?

If any answer is "no" → address before presenting to user.
