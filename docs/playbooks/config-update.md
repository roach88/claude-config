# Config Update Workflow

## Where things live
- Live config: `~/.claude/` (CLAUDE.md, rules/, scripts/, skills/, settings.json)
- Source repo: `~/Dev/tools/claude-config/`

## To modify config
1. Edit files in `~/.claude/` (live, immediate effect)
2. Copy changes to `~/Dev/tools/claude-config/`
3. Commit and push repo
4. Run `install.sh` on other machines to apply

## To add a new rule
- All projects: `~/.claude/rules/newrule.md`
- One project: `<project>/.claude/rules/newrule.md`

## To add a new hook
1. Create script in `~/.claude/scripts/`
2. Register in `~/.claude/settings.json` under appropriate lifecycle event
3. Test by triggering the event

## To add a new skill
1. Create `~/.claude/skills/<name>/SKILL.md`
2. Use YAML frontmatter with name, description, triggers
3. Update `~/.claude/tools.md` inventory

## Sync check
SessionStart hook warns if `~/.claude/CLAUDE.md` differs from repo version.
