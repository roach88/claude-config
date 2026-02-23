# Testing Protocol

## Core

One test at a time. Run it. Watch it pass. Then the next.

```
VERIFY: Ran [exact test name] — Result: [PASS/FAIL/DID NOT RUN]
```

DID NOT RUN → cannot mark complete.

---

## Flaky Tests

1. Run 3x consecutively, record pattern
2. Report: "Test X is flaky: [pattern]. Theory: [cause]"
3. Do NOT mark passing until 3/3 consistent
4. Flakiness is a bug — note even if not fixing now

Common causes: race conditions, shared state, external deps, order-dependent, time-sensitive.

---

## Slow Tests (>30s)

Can run in background, but verify individual failures. "9/10 passed" = failure.

---

## Test Isolation

Before blaming your code: run in isolation → check state pollution → check external deps.

---

## Bug Fix Flow

Reproduce with test → fix → verify test passes.

---

## Rule 0 Integration

Test failure IS a failure → STOP → report → wait for Q.
