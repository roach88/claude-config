# Psymon Setup Guide

**Complete installation and configuration guide for Claude Code**

---

## QUICK START (15 minutes)

### Step 1: Install the Skill (5 min)

**Option A: Copy to Claude Code skills directory** (Recommended)

```bash
# Navigate to psymon-skill directory
cd /Users/tyler/dev/tw/work/psymon-skill

# Copy to Claude Code skills directory
cp -r . ~/.claude/skills/psymon/

# Verify installation
ls ~/.claude/skills/psymon/
```

You should see:
- SKILL.md
- daily-flow.md
- reference.md
- examples.md
- templates/
- SETUP.md (this file)

**Option B: Symlink for easier updates**

```bash
# Create symlink instead of copy
ln -s /Users/tyler/dev/tw/work/psymon-skill ~/.claude/skills/psymon

# This way, updates to the source automatically reflect in Claude Code
```

### Step 2: Create Productivity Directory (5 min)

Psymon works with markdown files in `~/productivity/`. Let's create the minimal structure:

```bash
# Create directories
mkdir -p ~/productivity/meetings
mkdir -p ~/productivity/archive

# Create initial files
touch ~/productivity/today.md
touch ~/productivity/tasks.md
touch ~/productivity/projects.md
touch ~/productivity/inspiration.md
touch ~/productivity/shadow.md

# Verify structure
ls -la ~/productivity/
```

**Expected output:**
```
~/productivity/
├── meetings/
├── archive/
├── today.md
├── tasks.md
├── projects.md
├── inspiration.md
└── shadow.md
```

### Step 3: Initialize Files (5 min)

Let's add basic structure to key files:

**~/productivity/today.md:**
```bash
cat > ~/productivity/today.md << 'EOF'
# Today: [DATE]

## 🎯 Current Focus
**One Thing:**
**Support:**
**Hard Stop:**

## ✅ Tasks
- [ ]

## 📅 Meetings

## 💭 Notes

EOF
```

**~/productivity/tasks.md:**
```bash
cat > ~/productivity/tasks.md << 'EOF'
# Tasks

## Today
- [ ]

## This Week
- [ ]

## Backlog
- [ ]

## Blocked
- [ ]

EOF
```

**~/productivity/projects.md:**
```bash
cat > ~/productivity/projects.md << 'EOF'
# Projects

## Active

### [Project Name]
**Outcome:**
**Status:**
**Next:**

## On Hold

## Completed (Archive)

EOF
```

### Step 4: Test Psymon

Open Claude Code and try:

```
/psymon start my day
```

Or just:

```
start my day
```

Claude Code should auto-detect and load the Psymon skill!

**Expected response:** Psymon asks you questions about your day and helps you plan.

---

## DETAILED CONFIGURATION

### Skill Auto-Loading

Claude Code automatically loads skills based on their `description` field in SKILL.md. Psymon's description includes triggers like:

- "start my day"
- "task management"
- "focus"
- "overwhelm"
- "shadow work"

When you use these phrases, Claude Code loads Psymon automatically.

### Manual Skill Invocation

You can also explicitly invoke Psymon:

```
/psymon [your request]
```

For example:
```
/psymon break down this authentication task
/psymon help me with email triage
/psymon feeling overwhelmed today
```

---

## FILE ORGANIZATION

### Recommended Directory Structure

```
~/productivity/
├── today.md          # Daily hub (regenerated each morning)
├── tasks.md          # All tasks with checkboxes
├── projects.md       # Active projects
├── inspiration.md    # Idea inbox
├── shadow.md         # Reflection journal
├── meetings/         # Meeting notes by date
│   ├── 2025-01-20-sprint-review.md
│   ├── 2025-01-21-1on1-sarah.md
│   └── ...
└── archive/          # Completed items
    ├── 2025-01-completed-tasks.md
    ├── 2024-12-completed-tasks.md
    └── ...
```

### File Maintenance

**Daily:**
- Update `today.md` (Psymon helps with this)
- Check off completed items in `tasks.md`

**Weekly:**
- Archive completed tasks (move from tasks.md to archive/)
- Review `projects.md` status
- Process `inspiration.md` (act on or archive ideas)

**Monthly:**
- Archive old meeting notes
- Review and prune `shadow.md`
- Clean up stale projects

---

## INTEGRATION WITH EXISTING TOOLS

### Jira Integration

Psymon can help draft Jira updates but can't directly access Jira through Claude Code (no API access).

**Workflow:**
1. Copy Jira issue details into chat: "Jira-123: Implement auth routes"
2. Psymon helps you break down the task
3. When done, Psymon drafts Jira comment/update
4. You copy-paste to Jira

**Adding Jira links to tasks:**
```markdown
## Tasks

- [ ] Implement auth routes [JIRA-123](https://jira.company.com/browse/JIRA-123)
```

### Calendar Integration

Psymon will ask about your calendar rather than accessing it directly.

**Workflow:**
1. Psymon asks: "What's on your calendar today?"
2. You list meetings: "2pm sync with Sarah, 4pm sprint review"
3. Psymon incorporates this into planning

**Tip:** Set a recurring 9am reminder to check calendar before talking to Psymon.

### Git Integration

Psymon works well alongside your dev workflow:

```bash
# Your normal workflow
git status
git checkout -b feature/auth-routes

# Then ask Psymon for help
# "Break down implementing auth routes into atomic steps"

# Psymon creates tasks, you implement
# When ready to commit:
git add .
git commit -m "feat: add protected route wrapper component"
```

**Psymon doesn't:**
- Make commits
- Push code
- Create branches

**Psymon does:**
- Break down tasks
- Track progress
- Suggest commit messages (if asked)

---

## CUSTOMIZATION

### Adjusting File Locations

If you prefer a different directory than `~/productivity/`, update the file paths in your conversations with Psymon:

```
"Psymon, my productivity files are in ~/Documents/work-tracking/ instead"
```

Psymon will remember this preference and use the correct path.

### Adding Custom Templates

Add your own templates to the skill:

```bash
# Create custom template
cat > ~/.claude/skills/psymon/templates/standup-template.md << 'EOF'
# Standup: [DATE]

## Yesterday
-

## Today
-

## Blockers
-
EOF
```

Then ask Psymon:
```
"Create a standup note from the template"
```

### Adjusting Tone

Psymon's default tone is conversational and pragmatic. To adjust:

**More formal:**
```
"Psymon, please use more formal language in responses"
```

**More brief:**
```
"Psymon, keep responses ultra-brief (2-3 bullets max)"
```

**No Shadow work:**
```
"Psymon, skip Shadow work—just focus on task management"
```

Psymon will remember these preferences.

---

## TROUBLESHOOTING

### Psymon Not Loading

**Issue:** Skill doesn't activate when you say "start my day"

**Solutions:**
1. Check installation:
   ```bash
   ls ~/.claude/skills/psymon/SKILL.md
   # Should show the file exists
   ```

2. Try explicit invocation:
   ```
   /psymon start my day
   ```

3. Restart Claude Code

4. Check skill is enabled:
   - Claude Code → Settings → Skills
   - Ensure Psymon is listed and enabled

### File Permission Errors

**Issue:** Psymon can't read/write productivity files

**Solutions:**
1. Check file permissions:
   ```bash
   ls -la ~/productivity/
   # All files should be readable/writable by you
   ```

2. Fix permissions if needed:
   ```bash
   chmod 644 ~/productivity/*.md
   chmod 755 ~/productivity/meetings
   chmod 755 ~/productivity/archive
   ```

### Psymon Behavior Issues

**Issue:** Psymon isn't following protocols correctly

**Solutions:**
1. Clear Claude Code conversation history (start fresh)
2. Explicitly load protocols:
   ```
   /psymon load daily flow protocol
   ```
3. Check skill version:
   ```bash
   grep "Version:" ~/.claude/skills/psymon/SKILL.md
   # Should show 2.0.0
   ```

### Today.md Not Updating

**Issue:** Changes to today.md aren't persisting

**Solutions:**
1. Check file isn't read-only:
   ```bash
   ls -la ~/productivity/today.md
   ```

2. Verify Psymon has write access:
   ```
   "Psymon, can you read my today.md file?"
   ```

3. Manually save after changes (Claude Code should auto-save, but force if needed)

---

## ADVANCED CONFIGURATION

### Multiple Workspaces

If you manage multiple projects:

```
~/productivity/
├── personal/
│   ├── today.md
│   ├── tasks.md
│   └── ...
└── work/
    ├── today.md
    ├── tasks.md
    └── ...
```

Tell Psymon which context:
```
"Psymon, work in ~/productivity/work/ today"
```

### Linking to Code Projects

Add file links in your tasks:

```markdown
## Tasks

- [ ] Fix auth bug [src/auth/login.tsx:45](file:///Users/tyler/projects/app/src/auth/login.tsx#L45)
```

Click to jump directly to code.

### Automation with Scripts

Create helper scripts:

```bash
# ~/productivity/scripts/daily-setup.sh

#!/bin/bash

DATE=$(date +%Y-%m-%d)

# Copy yesterday's today.md to archive
if [ -f ~/productivity/today.md ]; then
    cp ~/productivity/today.md ~/productivity/archive/$(date -v-1d +%Y-%m-%d)-wrap.md
fi

# Create fresh today.md from template
cp ~/.claude/skills/psymon/templates/today-template.md ~/productivity/today.md
sed -i '' "s/\[DATE\]/$DATE/g" ~/productivity/today.md

echo "Daily setup complete for $DATE"
```

Run manually or schedule:
```bash
chmod +x ~/productivity/scripts/daily-setup.sh

# Run manually
~/productivity/scripts/daily-setup.sh

# Or schedule with cron
crontab -e
# Add: 0 8 * * * ~/productivity/scripts/daily-setup.sh
```

---

## MAINTENANCE & UPDATES

### Updating the Skill

When new versions of Psymon are released:

**If you copied files:**
```bash
cd /Users/tyler/dev/tw/work/psymon-skill
git pull  # or download new version

# Copy updates
cp -r . ~/.claude/skills/psymon/
```

**If you symlinked:**
```bash
cd /Users/tyler/dev/tw/work/psymon-skill
git pull  # Updates are automatically available to Claude Code
```

### Backing Up Your Data

Regularly backup your productivity files:

```bash
# Create backup
tar -czf ~/productivity-backup-$(date +%Y-%m-%d).tar.gz ~/productivity/

# Or use Time Machine / Cloud backup
```

### Version History

Check installed version:
```bash
head -20 ~/.claude/skills/psymon/SKILL.md | grep Version
```

View changelog:
```bash
cat ~/.claude/skills/psymon/CHANGELOG.md
# (if provided with updates)
```

---

## BEST PRACTICES

### Daily Routine

**Morning (5-10 min):**
1. Open Claude Code
2. Type: `start my day`
3. Answer Psymon's questions
4. Review generated plan in `today.md`
5. Begin with first task

**Throughout Day:**
- Ask Psymon when stuck: `break down [task]`
- Run focus sprints: `focus sprint`
- Capture ideas: `save this idea: [idea]`

**Evening (5 min):**
1. Type: `end day`
2. Review completions with Psymon
3. Journal in `shadow.md` if helpful
4. Note tomorrow's One Thing

### Weekly Routine

**Friday afternoon or Monday morning:**
1. Type: `weekly review`
2. Use template from `templates/weekly-review-template.md`
3. Clean up files (archive completed)
4. Plan next week's priorities

### When to Ask Psymon

**Good times:**
- ✅ Morning planning
- ✅ Stuck on where to start
- ✅ Feeling overwhelmed
- ✅ Need task breakdown
- ✅ Email feels unmanageable
- ✅ Before/after meetings
- ✅ End of day wrap

**Less useful:**
- ❌ Deep in flow state (don't interrupt)
- ❌ Simple tasks you can just do
- ❌ Decisions Psymon can't help with

---

## GETTING HELP

### In-Skill Help

Ask Psymon directly:
```
"Psymon, how do I use the focus sprint protocol?"
"Psymon, show me examples of Shadow work"
"Psymon, what frameworks do you know about?"
```

### Documentation

Read skill files:
```bash
# Core behaviors
less ~/.claude/skills/psymon/SKILL.md

# Detailed protocols
less ~/.claude/skills/psymon/daily-flow.md

# Framework reference
less ~/.claude/skills/psymon/reference.md

# Usage examples
less ~/.claude/skills/psymon/examples.md
```

### Common Questions

**Q: Can Psymon access my calendar/Jira automatically?**
A: No, Claude Code doesn't have those integrations. You'll manually input info when Psymon asks.

**Q: Does Psymon work offline?**
A: Claude Code requires internet, but your productivity files are local and always accessible.

**Q: Can multiple people use Psymon?**
A: Yes! Each user installs in their own `~/.claude/skills/` directory with their own `~/productivity/` files.

**Q: How much does this cost?**
A: Psymon is free. Claude Code requires Anthropic API access or Claude Pro subscription.

**Q: Can I modify Psymon's behavior?**
A: Yes! Edit SKILL.md to customize. It's your skill, make it yours.

---

## SUCCESS METRICS

After 1 week, you should notice:
- ✅ Clearer daily focus (One Thing identified most days)
- ✅ Better task completion (atomic steps help)
- ✅ Less morning overwhelm (structured planning)

After 1 month:
- ✅ Smoother transitions between tasks
- ✅ Better emotional regulation (Shadow work)
- ✅ Tasks don't pile up as much

After 3 months:
- ✅ System feels natural (less prompting needed)
- ✅ Higher output with less stress
- ✅ Patterns internalized

**If you're NOT seeing these:** Simplify. Go back to just "One Thing" daily. Remove features until it works.

---

## NEXT STEPS

You're all set up! Here's what to do now:

1. **Test it:** Open Claude Code and say `start my day`
2. **Use it daily:** Even just morning planning makes a difference
3. **Iterate:** Add features gradually as needed
4. **Give feedback:** Note what works and what doesn't
5. **Make it yours:** Customize templates, tone, and structure

**Remember:** The best productivity system is the one you actually use.

Start simple. Build gradually. Stay consistent.

---

**Setup Guide End**
**Version:** 2.0.0
**Last Updated:** 2025-01-20
