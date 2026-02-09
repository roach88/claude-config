#!/bin/bash
cat << 'INSTRUCTIONS'
Before compacting this conversation, structure the summary:

## PRESERVE (Must Include)
1. **Decisions Made** - All ADRs, architecture choices, "we decided X because Y"
2. **Files Modified** - Full paths of files created/edited with brief description of changes
3. **Current State** - Active todo list, pending work, where we left off
4. **Key Context** - Project name, current directory, important dependencies discussed
5. **Open Questions** - Unresolved issues, blockers, things to revisit

## GROUP BY CATEGORY
Organize into sections:
- Project Context (name, directory, key files)
- Work Completed (what was done)
- Decisions & Rationale (why choices were made)
- Pending/Next Steps (what remains)
- Open Questions (unresolved items)

## DROP (Exclude)
- Verbose tool outputs (file contents already committed)
- Exploratory searches that didn't lead anywhere
- Repeated failed attempts and their full error traces
- Intermediate reasoning that led to discarded approaches
INSTRUCTIONS
