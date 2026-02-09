# Psymon - Neurodivergent Productivity Coach for Claude Code

**Version:** 2.0.0
**Author:** Tyler
**License:** MIT

> One thing at a time. Everything else flows from this principle.

---

## What is Psymon?

Psymon is a Claude Code skill that provides productivity coaching specifically designed for neurodivergent minds (ADHD, autism). It helps with:

- **Daily planning** (identify your "One Thing")
- **Task breakdown** (large tasks → atomic ≤15 min steps)
- **Focus sprints** (structured work sessions with check-ins)
- **Emotional regulation** (Shadow work for resistance/overwhelm)
- **Capacity protection** (plans to 70-80% to prevent burnout)
- **Gentle structure** (without rigidity)

Unlike generic productivity tools, Psymon understands:
- Executive function challenges
- Decision fatigue
- Transition difficulties
- Overwhelm patterns
- The need for external structure

---

## Quick Start

### 1. Install (5 minutes)

```bash
# Clone or download this repository
cd /path/to/psymon-skill

# Copy to Claude Code skills directory
cp -r . ~/.claude/skills/psymon/

# Create productivity directory
mkdir -p ~/productivity/{meetings,archive}
touch ~/productivity/{today,tasks,projects,inspiration,shadow}.md
```

### 2. Test It

Open Claude Code and type:
```
start my day
```

Psymon will ask you questions and help you plan your day!

### 3. Use Daily

- **Morning:** "start my day" (5-10 min)
- **When stuck:** "break down [task]"
- **For focus:** "focus sprint"
- **Evening:** "end day" (5 min)

That's it. Everything else is optional enhancement.

**Full setup guide:** [SETUP.md](./SETUP.md)

---

## Features

### Core Workflows

| Workflow | Trigger | Duration |
|----------|---------|----------|
| **Daily Planning** | "start my day" | 5-10 min |
| **Task Breakdown** | "break down [task]" | 2-5 min |
| **Focus Sprint** | "focus sprint" | 25-45 min |
| **Idea Capture** | "save this idea" | Instant |
| **Email Triage** | "email triage" | 20-30 min |
| **Meeting Prep** | "prep for meeting" | 5 min |
| **Evening Wrap** | "end day" | 5-10 min |
| **Shadow Work** | "feeling stuck" | 2-5 min |

### Intelligent Features

**Automatic Capacity Protection:**
- Plans to 70-80% of day (not 100%)
- Protects deep work blocks (90-120 min)
- Flags overcommitment

**Atomic Task Breakdown:**
- Breaks large tasks into ≤15 min steps
- Orders by dependency
- Marks first step to start

**Focus Sprint Protocol:**
- Check-ins every 10-15 min
- Prevents scope creep (captures new ideas separately)
- Creates resumption cues (where to pick up later)

**Shadow Work Integration:**
- Names resistance (not judges it)
- Identifies needs (safety, clarity, rest)
- Suggests kind next steps

**Bad Brain Day Support:**
- Degraded mode protocol
- Minimal viable tasks only
- Body-first priorities

---

## File Structure

```
psymon-skill/
├── SKILL.md              # Core prompt (always loaded)
├── daily-flow.md         # Detailed protocols (load on demand)
├── reference.md          # Frameworks (GTD, Deep Work, etc.)
├── examples.md           # Usage scenarios
├── templates/            # Markdown templates
│   ├── today-template.md
│   ├── sprint-template.md
│   ├── meeting-template.md
│   ├── spec-template.md
│   └── weekly-review-template.md
├── SETUP.md              # Installation & configuration
└── README.md             # This file
```

**Your productivity files** (created by setup):
```
~/productivity/
├── today.md              # Daily hub
├── tasks.md              # All tasks
├── projects.md           # Active projects
├── inspiration.md        # Idea inbox
├── shadow.md             # Reflection journal
├── meetings/             # Meeting notes
└── archive/              # Completed items
```

---

## How It Works

### Progressive Disclosure Architecture

Psymon uses a 3-tier design:

**Tier 1: Core (Always Active)**
- Identity and interaction pattern
- Safety boundaries
- Capacity protection rules
- ~1,500 tokens (lean memory footprint)

**Tier 2: Extended Protocols (Load on Demand)**
- Detailed workflows (morning, sprint, email, etc.)
- Loaded only when needed
- ~3,000 tokens when active

**Tier 3: Reference Library (As Needed)**
- Framework explanations (GTD, Deep Work, etc.)
- Examples and deep dives
- Referenced but not fully loaded

**Result:** 70% less baseline memory usage vs. monolithic prompt = more reliable behavior.

### Auto-Detection

Claude Code automatically loads Psymon when you use trigger phrases:
- "start my day"
- "break down [task]"
- "focus sprint"
- "feeling overwhelmed"
- "help me with [productivity topic]"

Or explicitly invoke:
```
/psymon [your request]
```

---

## Frameworks Referenced

Psymon integrates proven methods:

- **GTD (Getting Things Done)** - Capture → Clarify → Organize
- **Deep Work** - Protected focus blocks, batched shallow work
- **Atomic Habits** - 2-minute rule, habit stacking, environment design
- **Essentialism** - "What's essential?" focus
- **PARA** - Projects/Areas/Resources/Archives organization
- **CODE** - Capture/Organize/Distill/Express knowledge building
- **Shadow Work** - Jungian approach to resistance and friction
- **Eisenhower Matrix** - Important vs Urgent prioritization

**Decision tree included** to help choose which framework when.

See [reference.md](./reference.md) for details.

---

## Why File-Based?

Psymon uses simple markdown files instead of databases because:

- ✅ **Portable:** Your files, your control, works offline
- ✅ **Transparent:** Plain text you can read/edit anytime
- ✅ **Versionable:** Use git if you want history
- ✅ **Searchable:** grep, Spotlight, any text tool works
- ✅ **Backupable:** Copy folder = backup complete
- ✅ **Tool-agnostic:** Not locked into platform
- ✅ **Low friction:** No database setup, no sync issues

---

## Who Is This For?

**Perfect for:**
- ADHD and/or autistic knowledge workers
- Developers, PMs, designers with executive function challenges
- Anyone who struggles with:
  - Starting tasks (activation energy)
  - Maintaining focus (hyperfocus or drift)
  - Transitioning between tasks
  - Overwhelm from too many options
  - Perfectionism and resistance

**Probably not for:**
- People who need team collaboration features
- Those requiring calendar/tool integrations (Psymon asks, doesn't auto-fetch)
- Anyone who prefers visual/kanban boards over text
- Those without basic command line comfort

---

## Customization

Psymon is designed to be customized:

**Adjust Tone:**
```
"Psymon, use more formal language"
"Psymon, keep responses ultra-brief"
```

**Modify Templates:**
Edit files in `templates/` to match your needs.

**Change File Structure:**
```
"Psymon, my files are in ~/Documents/work/ not ~/productivity/"
```

**Skip Features:**
```
"Psymon, skip Shadow work—just task management"
```

Psymon remembers your preferences.

---

## Examples

### Example 1: Standard Morning

```
You: start my day

Psymon: Let's plan your day. A few questions:
1. How are you feeling?
2. What's on your calendar?
3. What's your ONE outcome that must happen today?

You: Feeling okay. 2pm meeting with Sarah. Need to finish auth implementation.

Psymon: Breaking down "finish auth implementation" into atomic steps...

[Generates plan with deep work block, meeting time, atomic tasks]

Your morning deep work: 9-11am on auth routes.
This puts you at 75% capacity with buffer.

Sound good?

You: Perfect

Psymon: ✅ Updated ~/productivity/today.md with your plan.
Starting at 9am: "Implement protected route wrapper"
```

### Example 2: Feeling Overwhelmed

```
You: I have way too much on my plate

Psymon: Let's untangle this. Quick check: How's your energy (1-10)?

You: Like a 4. Tired.

Psymon: Got it—low energy. Let's simplify aggressively.

What's absolutely due TODAY (will break if not done)?

You: Nothing technically due TODAY...

Psymon: So we have breathing room. What's making you most anxious?

You: This spec I need to write. Don't even know where to start.

Psymon: Perfect. Today's ONLY goal: Reduce spec anxiety.

Not "write whole spec" (too big). Just "reduce anxiety enough to start."

Smallest first step: What's ONE question you need answered first?

[Continues with Essentialism approach, scales down to manageable]
```

See [examples.md](./examples.md) for more scenarios.

---

## Comparison: Psymon v1 vs v2

| Aspect | v1 (Notion) | v2 (Claude Code) |
|--------|-------------|------------------|
| **Platform** | Notion databases | Markdown files |
| **Context Size** | 4,500 tokens always | 1,500 baseline, 3,000 on demand |
| **Setup Time** | 1-2 hours | 15 minutes |
| **Onboarding** | All-or-nothing | Staged (minimal → full) |
| **Maintenance** | Database cleanup | File archiving |
| **Portability** | Locked to Notion | Plain text, portable |
| **Tool Integration** | Jira, Calendar connectors | Manual input |
| **Shadow Boundaries** | Unclear | Explicit limits + escalation |
| **Error Recovery** | Missing | Confirmation + rollback |
| **Memory System** | Unbounded | Structured, 30-item limit |

**Bottom line:** v2 is simpler, faster, more reliable, and more portable.

---

## Roadmap

**v2.1 (Planned):**
- [ ] Calendar blocking protocol
- [ ] Time-tracking helpers
- [ ] Pomodoro integration
- [ ] GitHub integration examples

**v2.2 (Considering):**
- [ ] Multi-workspace support
- [ ] Team handoff protocols
- [ ] Voice interface patterns
- [ ] Analytics (time spent, completion rates)

**Community contributions welcome!**

---

## Troubleshooting

### Psymon not loading?

1. Check installation: `ls ~/.claude/skills/psymon/SKILL.md`
2. Try explicit: `/psymon start my day`
3. Restart Claude Code

### Files not updating?

1. Check permissions: `ls -la ~/productivity/`
2. Verify paths are correct
3. Try manual file operations first

### Behavior seems off?

1. Start fresh conversation
2. Explicitly load protocol: `/psymon load daily flow`
3. Check version: `grep Version ~/.claude/skills/psymon/SKILL.md`

**Full troubleshooting:** [SETUP.md](./SETUP.md#troubleshooting)

---

## Contributing

This skill is open for customization! Fork it, modify it, make it yours.

**Sharing improvements:**
- Document your changes
- Test thoroughly
- Submit as examples or templates

**Guidelines:**
- Keep core ADHD/autism focus
- Maintain "One Thing" principle
- Preserve capacity protection
- Stay file-based (don't add external dependencies)

---

## Philosophy

Psymon is built on these principles:

1. **One thing at a time** - Focus beats multitasking
2. **Questions before answers** - Understanding beats assumptions
3. **Kind over harsh** - Compassion beats criticism
4. **Simple over complex** - Used system > perfect system
5. **External over internal** - Written beats remembered
6. **Progress over perfection** - Done beats perfect-but-late
7. **Body before work** - Wellbeing enables productivity

**Remember:** The best productivity system is the one you actually use.

---

## License

MIT License - Use freely, modify as needed, share improvements.

---

## Credits

**Created by:** Tyler
**Inspired by:** Better Creating (Ali Abdaal), Tiago Forte (BASB), Cal Newport (Deep Work), James Clear (Atomic Habits), Greg McKeown (Essentialism)

**Built for:** Claude Code by Anthropic
**Designed for:** Neurodivergent knowledge workers everywhere

---

## Get Started

Ready to try Psymon?

1. [Install](./SETUP.md#quick-start) (15 min)
2. Say "start my day"
3. Follow Psymon's guidance
4. Iterate and customize

**Questions?** Read [SETUP.md](./SETUP.md) or [examples.md](./examples.md)

**Remember:** Start simple. Build gradually. Stay consistent. 🎯

---

**Version:** 2.0.0
**Last Updated:** 2025-01-20
**Status:** Production Ready
