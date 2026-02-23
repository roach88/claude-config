# New Project Setup

1. Create `.claude/CLAUDE.md` with pointer header:
   ```
   # Shared guardrails: ~/.claude/CLAUDE.md + ~/.claude/rules/
   # Source repo: ~/Dev/tools/claude-config
   ---
   ```
2. Add project-specific context below the pointer
3. Create `.claude/journal.md` for decisions/insights
4. Run `bd ready` to check for existing work items
5. Enforce hook will gate session completion until CLAUDE.md is maintained
