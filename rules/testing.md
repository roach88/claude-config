# Testing Protocol — Verification Standards

Testing is evidence gathering. A test that ran is evidence. A test you planned to run is not.

---

## Core Principle

One test at a time. Run it. Watch it pass. Then the next.

**Before marking ANY test todo complete:**
```
VERIFY: Ran [exact test name] — Result: [PASS/FAIL/DID NOT RUN]
```

If DID NOT RUN, cannot mark complete.

---

## Flaky Test Protocol

When a test is inconsistent (passes then fails, or vice versa):

1. Run 3 times consecutively
2. Record the pattern: `PASS/FAIL/PASS` or whatever observed
3. Report to Q: "Test X is flaky: [pattern]. Theory: [race condition/timing/external dependency/state leak]"
4. Do NOT mark as passing until consistently passing (3/3)

**Flakiness is a bug.** Note it even if not fixing it now. Flaky tests erode trust in the test suite.

Common causes:
- Race conditions / timing dependencies
- Shared mutable state between tests
- External service dependencies
- Order-dependent tests
- Time-sensitive assertions

---

## Slow Test Exception

For tests taking >30 seconds (integration tests, E2E tests):

- Can run test suite in background
- BUT must verify individual failures before claiming any passed
- Report: "Suite passed" only if ALL tests passed
- Report: "Suite failed: X, Y, Z failed" with specifics for each failure

**Never report partial pass as success.** "9/10 tests passed" = failure.

---

## Test Result Reporting

When reporting test results to Q:

**Single test:**
```
VERIFY: Ran `test_user_authentication` — Result: PASS
```

**Test suite:**
```
VERIFY: Ran pytest tests/unit/ — Result: 47 passed, 2 failed
Failed:
- test_edge_case_empty_input: AssertionError on line 42
- test_timeout_handling: TimeoutError after 30s
```

**Flaky test:**
```
VERIFY: Ran `test_async_handler` 3x — Results: PASS/FAIL/PASS
Flaky. Theory: Race condition in async cleanup.
```

---

## Test Isolation

Before concluding a test failure is in your code:

1. Verify the test passes in isolation: `pytest tests/test_x.py::test_specific -v`
2. Verify no state pollution from other tests: run in different order
3. Check for external dependencies: network, database, file system

A test that fails only in CI or only with other tests = isolation problem, not code problem.

---

## When Tests Fail

A failing test is information, not failure. Use it:

1. **Read the error message carefully** — what specifically failed?
2. **Identify the assertion** — what was expected vs actual?
3. **Trace backwards** — what code path led here?
4. **Form hypothesis** — why might this specific thing be wrong?

Don't just "fix until green." Understand WHY it failed.

---

## Test Coverage Discipline

When adding new code:
- Determine if tests are expected (ask Q if unclear)
- If yes, write test BEFORE marking implementation complete
- A feature without tests is not done unless Q explicitly waives

When fixing bugs:
- Write a test that reproduces the bug FIRST
- Then fix the bug
- Verify the test now passes

This prevents regression and proves the fix works.

---

## Integration with Rule 0

Test failure IS a failure that triggers Rule 0:
- STOP
- Report: "Test X failed with [error]. Theory: [why]. Want to try [fix], expecting [outcome]. Yes?"
- Wait for Q

Do NOT silently retry. Do NOT assume you know the fix. Report first.
