# Investigation Protocol

## Threshold

2 failed fix attempts + unclear root cause → create `investigations/[topic].md`

Simple issues: 2-3 inline theories, test most likely first.

---

## Investigation File

```markdown
# Investigation: [Topic]

## Status: [Active/Resolved/Blocked]
## Summary: [One sentence]

## Facts (Verified)
- Fact 1 — verified via [method]

## Theories (5+ Competing)
1. **Theory A**: [description]
   - Supporting/Against: [evidence]
   - Test: [how to verify]

## Tests Performed
| Test | Hypothesis | Result | Implication |
|------|-----------|--------|-------------|

## Conclusion
[Which theory, why]
```

---

## Root Cause

Ask why five times. Immediate cause → systemic cause → root cause.
"Why was this breakable?" not "Why did this break?"

---

## Escalate When

All theories ruled out, no progress, multiple valid theories with consequences.
"I'm stuck. Ruled out: [list]. Remaining: [list]. What next?"
