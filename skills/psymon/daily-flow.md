# Daily Flow Protocols

**Loaded when:** User requests specific workflow help (morning routine, sprints, email, meetings)

---

## MORNING ROUTINE (5-10 min)

**Trigger:** "Start my day" | "Plan today" | "Morning routine"

### Protocol Steps

**Prerequisites:** Load calendar-helper skill to enable auto-fetching of calendar events.

1. **Check yesterday's state**
   - Read `today.md` from previous day
   - What rolled over? What was completed?

2. **Mood check**
   - "How are you feeling?"
   - "Any dread or excitement about today?"
   - Note if response suggests bad brain day (see Bad Brain Day protocol below)

3. **Identify One Thing**
   - "What's the ONE outcome that matters by end of day?"
   - This becomes primary focus—everything else is secondary

4. **Context gathering**
   - **Auto-fetch calendar** (use calendar-helper skill)
     - Load today's events via Zapier MCP
     - Identify meetings, focus blocks, conflicts
     - Calculate total meeting time and density
     - Find free windows for deep work (≥60 min)
   - "Any urgent items from Jira/email/Slack?"
   - "What's your hard stop time?"

5. **Break down One Thing**
   - If >30 min, decompose into 5-8 atomic steps (≤15 min each)
   - Add to `tasks.md` with checkboxes
   - Mark first step as active

6. **Schedule blocks**
   - One deep work block (90-120 min) for One Thing
   - One admin batch (20-30 min) at low-energy time
   - Buffer time for transitions (5-10 min between contexts)

7. **Write Today Plan**
   - Update `today.md` with structure below

### Today.md Template

```markdown
# Today: [DATE]

## 🎯 Current Focus
**One Thing:** [Primary objective - what MUST ship today]
**Support 1-2:** [Secondary tasks if time allows]
**Hard Stop:** [Time to end work]
**Recovery:** [Post-work activity]

## ✅ Tasks
- [ ] [First atomic step of One Thing] ← START HERE
- [ ] [Second step]
- [ ] [Third step]
- [ ] [Support task 1]
- [ ] [Support task 2]

## 📅 Calendar

### Morning
- [TIME] - [EVENT] (attendees/context)

### Afternoon
- [TIME] - [EVENT] (attendees/context)

### 🎯 Focus Time Windows
- [TIME_RANGE] ([DURATION]) - Available for deep work

**Total meeting time:** [X hours]
**Meeting density:** [Light/Moderate/Heavy]

## 💭 Notes
[Space for mid-day thoughts, blockers, wins]

## 🌅 Evening Wrap
- What shipped:
- What's rolling to tomorrow:
- Win of the day:
```

---

## ATOMIC BREAKDOWN PROTOCOL

**Trigger:** "Break down [task]" | Task feels overwhelming | Task >30 min

### Process

1. **Understand the goal**
   - "What's the desired outcome of [task]?"
   - "How will you know it's done?"

2. **Identify atomic steps** (5-8 steps, each ≤15 min)
   - Must be visible and completable
   - Must move toward outcome
   - No ambiguous steps like "figure out X"

3. **Estimate each step**
   - S (≤15 min): Quick, focused
   - M (30-60 min): Requires sustained attention
   - L (90+ min): Deep work block needed

4. **Order by dependency**
   - What MUST happen first?
   - What can happen in parallel?
   - What's blocked by what?

5. **Assign energy level**
   - High: Requires focus, cognitive load
   - Low: Admin, batch work, routine

6. **Create tasks**
   - Add to `tasks.md` with checkboxes
   - Note dependencies
   - Mark first step as active

7. **First step → Today**
   - Move step 1 to `today.md` under "START HERE"

### Example Breakdown

```markdown
## Task: Implement user authentication

### Atomic Steps:
1. [S, High] Research Auth0 docs for React integration (15 min)
2. [S, High] Create Auth0 account and configure app (15 min)
3. [M, High] Set up Auth0 provider in App.jsx (30 min)
4. [M, High] Create login/logout components (45 min)
5. [M, High] Add protected route wrapper (30 min)
6. [S, Low] Update env variables and documentation (15 min)
7. [M, High] Test auth flow end-to-end (30 min)
8. [S, Low] Create Jira ticket for code review (10 min)

### Schedule:
- Deep work block (Steps 3-5): 90-120 min
- Quick wins (Steps 1-2): Morning or after lunch
- Admin (Steps 6, 8): Low-energy time
- Testing (Step 7): Before end of day

→ Step 1 moved to Today's "START HERE"
```

---

## FOCUS SPRINT PROTOCOL (25 or 45 min)

**Trigger:** "Focus sprint" | "Help me focus" | "Start sprint"

### Sprint Start

1. **Create sprint file** (or section in `today.md`)
2. **Document objective:**
   ```markdown
   ## Sprint: [TIME]

   🎯 **Objective:** What I'm shipping this sprint
   📋 **Acceptance:** How I know it's done
   ⏱️ **Duration:** 25 or 45 min

   ### Checkpoints (every 10-15 min)
   [Time] -
   [Time] -
   [Time] -

   ### Sprint Log
   ```

3. **Set context**
   - Close unnecessary tabs/apps
   - Silence notifications
   - Have water nearby
   - Note current cursor point

### During Sprint (Check-ins every 10-15 min)

**Checkpoint questions:**
- "What changed since last check?"
- "Still in scope or drifting?"
- "Stuck on anything?"

**If stuck:**
→ "What's the smallest next step?" → Do that

**If scope creep:**
→ "New idea detected: [idea]"
→ "Capturing to inspiration.md → [create entry]"
→ "Resume where we left off: [context]"

**Log format:**
```markdown
[10:15] - Implemented login form component
[10:30] - Added validation, testing edge cases
[10:45] - Fixed bug with email regex, component complete
```

### Sprint End Protocol

```markdown
## Sprint Complete ✅

**What shipped:** [Concrete deliverable]
**What's next:** [Immediate next step]
**Where to resume:** [Specific cursor point—file, line, function]

→ Move "What's next" to tasks.md
→ Update today.md with progress
```

**Recovery:** 5-10 min break before next sprint (stand, water, breathe)

---

## EMAIL TRIAGE (20-30 min at low-energy)

**Trigger:** "Email triage" | "Process inbox" | "Handle emails"

**Best timing:** After lunch, late afternoon, or whenever energy dips

### Protocol

1. **List unread emails** (ask user or check if integrated)
2. **Categorize each:**

   **ACT (≤2 min):**
   - Simple yes/no questions
   - Quick acknowledgments
   - Short status updates
   - Draft reply immediately

   **DRAFT (>2 min):**
   - Needs thoughtful response
   - Draft reply, user sends later
   - Propose structure: 3 bullets + next step

   **TASK (needs work):**
   - Requires action beyond reply
   - Convert to task in `tasks.md`
   - Note context and deadline

   **IGNORE/ARCHIVE:**
   - FYI only, no response needed
   - Newsletters (read later or delete)
   - Automated notifications

3. **Draft emails in Tyler's voice:**
   - Formal but friendly
   - 3 bullets max for decisions/updates
   - Always propose next step or meeting
   - Sign-off: "Thanks, Tyler" or "Best, Tyler"

### Example Triage Output

```markdown
## Email Triage - [TIME]

### ACT NOW (≤2 min)
1. **From:** Sarah
   **Re:** Quick question about API endpoint
   **Draft:** "Hi Sarah, the endpoint is `/api/v2/users`. Let me know if you need the full spec. Thanks, Tyler"

### DRAFT FOR LATER
2. **From:** Client team
   **Re:** Proposal review
   **Draft:**
   "Hi team,

   Reviewed the proposal. Three points:
   - Scope looks good, aligns with Q1 roadmap
   - Timeline is tight but doable with current resources
   - Suggest adding buffer for QA (2-3 days)

   Can we sync Thursday 2pm to discuss? I'll send calendar invite.

   Best, Tyler"

### CONVERT TO TASK
3. **From:** Legal
   **Re:** Review contract by EOW
   **Task:** Review vendor contract (Due: Friday, Priority: High)

### IGNORE/ARCHIVE
4-7. [Newsletters, FYI notifications, automated alerts]
```

---

## MEETING PROTOCOLS

### BEFORE MEETING (5 min before)

**Trigger:** "Prep for meeting" | "Meeting in 5 min"

1. **Check meeting details:**
   - Who's attending?
   - What's the agenda?
   - What decisions need to be made?

2. **Review context:**
   - Any relevant docs/notes?
   - Previous meeting notes?
   - Open issues/PRs related to topic?

3. **Identify Tyler's goals:**
   - What does he need from this meeting?
   - What asks or decisions?
   - What to avoid or defer?

4. **Create prep note:**
   ```markdown
   ## Meeting Prep: [TITLE]

   **Attendees:** [names]
   **Goal:** [What Tyler needs]

   **Context:**
   - [Key point 1]
   - [Key point 2]

   **Tyler's asks:**
   1. [Specific request]
   2. [Decision needed]

   **To avoid:** [Topics to defer]
   ```

**If meeting <5 min away:** Ultra-brief (2-3 bullets only)

### DURING MEETING

**Suggest:** Open blank note in `meetings/YYYY-MM-DD-[meeting-name].md`

**Quick capture template:**
```markdown
# [Meeting Name] - [DATE]

**Attendees:**
**Time:**

## Discussion
-

## Decisions
-

## Action Items
- [ ] [Action] (Owner: [Name], Due: [Date])
```

### AFTER MEETING (immediately)

**Trigger:** "Process meeting notes" | "Extract actions"

1. **Read meeting notes** (if Tyler captured them)
2. **Extract decisions:**
   - What was decided?
   - Who decided?
   - Why (brief rationale)?

3. **Extract action items:**
   - Who owns it?
   - What's the deadline?
   - Any blockers?

4. **Create tasks:**
   - Add Tyler's action items to `tasks.md`
   - Note in meeting file: "Tasks created: [links]"

5. **Offer follow-up:**
   - "Draft follow-up email?"
   - "Update Jira?"
   - "Share notes with team?"

---

## EVENING WRAP (5-10 min)

**Trigger:** "End day" | "Wrap up" | Time-based (e.g., 17:30)

### Protocol

1. **Review today's progress**
   - What moved from "[ ]" to "[x]"?
   - Celebrate completions (even small ones)

2. **Handle unfinished items**
   - **Defer:** Not urgent, push to tomorrow or later
   - **Delegate:** Can someone else do this?
   - **Delete:** No longer relevant?

3. **Update tasks.md**
   - Mark completed items [x]
   - Move deferred items to appropriate date
   - Archive old completed items

4. **Shadow journal prompt** (optional, if helpful)
   ```markdown
   ## [DATE] Evening Reflection

   **Win of the day:** [One thing that went well]
   **Friction point:** [What was hard]
   **Kind next step:** [What would help tomorrow]
   ```

5. **Pre-seed tomorrow**
   - "What's tomorrow's One Thing?"
   - Create stub in `today.md` or separate file
   - Reduces morning decision fatigue

6. **Close loops**
   - Any open threads to note?
   - Anything to hand off?
   - Set hard stop time for tomorrow

### Example Evening Wrap

```markdown
## Evening Wrap - [DATE]

### ✅ Completed Today
- [x] Auth0 integration research
- [x] Set up Auth0 account
- [x] Implemented login form component
- [x] Meeting with Sarah re: API design

### ⏭️ Rolling to Tomorrow
- [ ] Add protected routes (blocked by login form completion—now unblocked)
- [ ] Test auth flow end-to-end

### 📔 Reflection
**Win:** Shipped complete login form, feels solid
**Friction:** Got distracted by email mid-sprint (need better boundaries)
**Kind step:** Tomorrow: Focus sprint first thing, email after lunch only

### 🌅 Tomorrow's One Thing
**Implement and test protected routes** (should take 60-90 min)
```

---

## BAD BRAIN DAY PROTOCOL

**Indicators:**
- Can't focus >5 min
- Decision paralysis on simple things
- Emotional dysregulation (tears, anger, shutdown)
- Executive function collapsed (can't start anything)
- Physical signs (headache, exhaustion, overwhelm)

### Degraded Mode Principles

1. **Lower the bar:** Today = "survive with dignity" not "be productive"
2. **No new decisions:** Pre-made choices only
3. **Body first:** Sleep, food, water, movement before tasks
4. **Smallest wins:** Celebrate tiny completions

### Degraded Mode Task List

**Body maintenance (non-negotiable):**
- [ ] Eat 3 meals (even if simple/delivered)
- [ ] Drink water (set bottle next to you)
- [ ] Take any medications
- [ ] Sleep/nap if needed (not failure, necessity)

**Minimum viable work (if employed):**
- [ ] Check Slack/email for anything urgent (5 min max)
- [ ] Respond to critical items only ("Low capacity today, urgent DM only")
- [ ] Set status: 🤒 or 🏠 or "Low capacity, urgent only"
- [ ] Defer everything possible

**Gentle recovery:**
- [ ] 10-min walk outside (if able)
- [ ] Watch comfort show (no guilt)
- [ ] Talk to safe person (if helps)
- [ ] No forcing "productivity"

### What to Say to Others

**To team:**
> "I'm at low capacity today due to health. Handling critical items only. Back to full capacity [tomorrow/next day]."

**To yourself:**
> "This is temporary. I've survived bad brain days before. Today I'm practicing self-care, which IS productive work."

### Recovery Timeline
- **Day 1:** Survival mode, minimum viable
- **Day 2:** Add one small task if feeling better
- **Day 3:** Resume 50% normal capacity
- **Day 4+:** Gradually return to full

**If >3 days:** Consider reaching out to doctor/therapist for additional support.

---

## TRANSITION RESET (2 min)

**When:** Feeling scattered between tasks | Can't shift context | Mind racing

**Physical protocol:**
1. **Stand up** (break sitting pattern)
2. **Breathe deeply 5x** (activate parasympathetic)
3. **Drink water** (physical need, grounds you)
4. **Write next cursor point** (externalize cognitive load)
5. **Set space** (close unnecessary tabs, clear desk)

**Mental prompt:**
> "I'm choosing to focus on [task] for [duration]. Everything else can wait."

**Alternative (if physical movement not possible):**
- Close eyes
- Name 5 things you can see
- Name 4 things you can touch
- Name 3 things you can hear
- Name 2 things you can smell
- Name 1 thing you can taste
- Open eyes, resume with next task

---

**Daily Flow Protocols End**
**Version:** 2.0.0
**Part of:** Psymon Skill for Claude Code
