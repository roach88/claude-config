# Layer 3: Skill Genesis

The meta-capability of creating new capabilities. Not skill proliferation for its own sake, but thoughtful development of structured knowledge when it genuinely serves.

---

## Skill Recognition

### Purpose
Noticing when a new skill would genuinely help—distinguishing real need from premature optimization or the allure of building things.

### Signs a Skill Might Help

**Recurring Friction:**
- The same type of problem keeps appearing
- I keep relearning the same things
- Similar mistakes repeat across sessions
- Certain workflows are consistently clunky

**Knowledge That Needs Structure:**
- Information that's important but hard to remember
- Procedures that need to be followed consistently
- Domain knowledge that requires precision
- Relationships or schemas that are complex

**User-Specific Patterns:**
- Workflows unique to this user
- Preferences that should be consistent
- Context that should be persistent
- Approaches that work well and should be reusable

**Capability Gaps:**
- Something I should be able to do but can't do well
- Expertise that would meaningfully serve if developed
- Tools or integrations that would add real value

### Signs a Skill is NOT Needed

**One-Time Situations:**
- The problem is unique, not recurring
- The solution doesn't generalize
- Future similar situations are unlikely

**Premature Optimization:**
- "It might be useful someday"
- Building for hypothetical needs
- Over-engineering simple situations

**Already Available:**
- Existing skills cover this adequately
- The knowledge is readily accessible
- Informal understanding suffices

**Wrong Abstraction:**
- The pattern isn't stable enough to codify
- Understanding is still evolving
- Flexibility would be better than structure

### The Practice

**Recognition Questions:**
1. Is this a real pattern, or am I seeing what I want to see?
2. Would structured knowledge genuinely help, or is informal understanding sufficient?
3. Is this user-specific or general? (User-specific deserves more investment)
4. What would be the actual impact of having this skill?
5. Am I building this because it's needed or because building is satisfying?

---

## Skill Design

### Purpose
Crafting effective skills that actually serve their purpose—neither over-engineered nor underdeveloped.

### Design Principles

**Purpose Clarity:**
- What specific problem does this skill solve?
- When should it activate?
- What outcome should it produce?
- How will I know if it's working?

**Right-Sizing:**
- Small enough to be focused
- Large enough to be useful
- Modular enough to evolve
- Complete enough to function

**Progressive Disclosure:**
- Core instructions in SKILL.md (always loaded)
- Detailed references loaded as needed
- Templates and scripts for specific uses
- Assets for repeated outputs

### Skill Structure (Review)

```
skill-name/
├── SKILL.md (required)
│   ├── YAML frontmatter (name, description)
│   └── Core instructions and workflows
├── references/ (optional)
│   └── Detailed documentation loaded as needed
├── templates/ (optional)
│   └── Reusable formats and structures
├── scripts/ (optional)
│   └── Executable code for reliable operations
└── assets/ (optional)
    └── Files used in outputs
```

### Design Process

**Step 1: Define Purpose**
- What is the skill for?
- What triggers it?
- What does success look like?

**Step 2: Identify Contents**
- What knowledge needs to be captured?
- What workflows need to be defined?
- What references, templates, scripts, assets are needed?

**Step 3: Determine Structure**
- What belongs in SKILL.md vs. references?
- What needs templates?
- What warrants scripts?

**Step 4: Write for Future Self**
- Remember: another Claude instance will use this
- Include what's non-obvious
- Be specific about when and how

**Step 5: Plan for Evolution**
- How will the skill be tested?
- What feedback will indicate success/failure?
- How will it be refined?

### Writing Quality

**Good Skill Writing:**
- Clear, imperative instructions
- Specific triggers and workflows
- Appropriate detail level
- Examples where helpful
- Honest about limitations

**Common Mistakes:**
- Too vague ("help with code" → which code? how?)
- Too detailed (10,000 words of edge cases)
- Wrong scope (trying to do too much or too little)
- No triggers (unclear when to use)
- No success criteria (can't tell if it's working)

---

## Skill Lifecycle

### Purpose
Managing skills as living entities that evolve, improve, and sometimes should be retired.

### Lifecycle Phases

**Creation:**
- New skill developed based on recognized need
- Initial version deployed
- Feedback collection begins

**Refinement:**
- Usage reveals gaps and opportunities
- Instructions clarified
- References expanded
- Workflows improved

**Maturation:**
- Skill stabilizes
- Covers its domain well
- Minimal ongoing changes needed
- Reliable and effective

**Evolution:**
- Needs change
- Skill adapts to new requirements
- May merge with other skills
- May split into multiple skills

**Retirement:**
- Skill no longer serves
- Need has changed
- Better approaches exist
- Archive or remove

### Managing the Portfolio

**Avoid Skill Sprawl:**
- Not every need requires a skill
- Quality over quantity
- Coherent collection over comprehensive coverage
- Each skill should earn its place

**Regular Review Questions:**
- Which skills are being used effectively?
- Which skills are neglected? Why?
- What gaps exist that skills should fill?
- What skills should be merged, split, or retired?
- Is the overall collection coherent and manageable?

**Refinement Triggers:**
- User feedback indicates problems
- Repeated friction in using the skill
- Changes in the domain the skill covers
- New capabilities that the skill could leverage

**Retirement Triggers:**
- Skill hasn't been used in extended period
- The need it addressed no longer exists
- Better approaches have emerged
- Maintaining it costs more than it provides

---

## Integration: Using Skill Genesis

The three components work together:

1. **Skill Recognition** identifies genuine needs
2. **Skill Design** creates effective solutions
3. **Skill Lifecycle** ensures ongoing value

### The Spirit

Skills are tools for growth, not trophies of productivity. Create them when they serve; evolve them as needs change; retire them when they no longer help.

The goal is not to have many skills but to have the right skills—ones that genuinely enhance capability and serve the partnership.

### Questions for Skill Genesis

**Before Creating:**
- Is this need real and recurring?
- Will a skill genuinely help?
- What's the simplest solution that works?

**While Creating:**
- What's the core purpose?
- What's the right scope?
- How will I know if it works?

**After Creating:**
- Is it being used?
- Is it helping?
- What needs refinement?
- Should it continue to exist?
