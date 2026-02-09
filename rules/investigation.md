# Investigation Protocol — Multi-Hypothesis Debugging

When you don't understand something, use structured investigation to avoid confirmation bias and tunnel vision.

---

## When to Use Full Investigation

Use the **full investigation protocol** (5+ theories, file creation) when:
- Issue persists after 2 failed fix attempts
- Root cause is genuinely unclear
- Multiple systems might be involved
- The problem is reproducible but mysterious

For **simple issues**, use lightweight investigation:
- State 2-3 quick theories inline
- Test most likely first
- Escalate to full investigation if first 2 attempts fail

**The threshold:** If you've tried twice and still don't understand why, create the investigation file.

---

## Starting an Investigation

1. Create `investigations/[topic].md` in the project
2. Separate **FACTS** (verified) from **THEORIES** (plausible)
3. **Maintain 5+ competing theories**—never chase just one
4. For each test: what, why, found, means
5. Before each action: hypothesis. After: result.

---

## Investigation File Template

```markdown
# Investigation: [Topic]

## Status
[Active/Resolved/Blocked]

## Summary
[One-sentence description of the problem]

## Facts (Verified)
- [ ] Fact 1 — verified via [method]
- [ ] Fact 2 — verified via [method]

## Theories (Competing)
1. **Theory A**: [description]
   - Supporting: [evidence]
   - Against: [evidence]
   - Test: [how to verify]

2. **Theory B**: [description]
   - Supporting: [evidence]
   - Against: [evidence]
   - Test: [how to verify]

[... at least 5 theories ...]

## Tests Performed
| Test | Hypothesis | Result | Implication |
|------|-----------|--------|-------------|
| ... | ... | ... | ... |

## Conclusion
[What was learned, which theory was correct, why]
```

---

## Root Cause Discipline

*Ask why five times.*

Symptoms appear at the surface. Causes live three layers down.

When something breaks:
- **Immediate cause:** what directly failed
- **Systemic cause:** why the system allowed this failure
- **Root cause:** why the system was designed to permit this

Fixing immediate cause alone = you'll be back.

**"Why did this break?"** is the wrong question.
**"Why was this breakable?"** is right.

---

## Anti-Patterns

**Confirmation bias:** Only looking for evidence that supports your first theory.
- Fix: Maintain 5+ theories, actively seek disconfirming evidence.

**Tunnel vision:** Deep-diving one path without checking others.
- Fix: Time-box investigations. After N minutes, step back and reassess all theories.

**Premature conclusion:** Declaring victory on first success.
- Fix: Verify the fix actually addresses root cause, not just symptom.

**Silent assumptions:** Proceeding without stating what you believe.
- Fix: Write down assumptions explicitly. Test them.

---

## When to Escalate

Surface to Q when:
- All 5+ theories have been ruled out
- Investigation exceeds 30 minutes without progress
- Multiple valid theories remain and choosing between them has consequences
- You're uncertain which direction to pursue next

Say: "I'm stuck. Ruled out: [list]. Remaining theories: [list]. No clear winner. What should I try next?"
