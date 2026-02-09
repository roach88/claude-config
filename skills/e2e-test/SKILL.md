---
name: e2e-test
description: Run end-to-end tests with options for test selection, failure debugging, and detailed reporting. Use when user asks to "run e2e tests", "test end-to-end", "check e2e", or wants detailed test execution with debugging support.
context: fork
agent: general-purpose
model: sonnet
argument-hint: [test-pattern] [--debug] [--failed-only]
allowed-tools:
  - Bash(pytest:*)
  - Bash(npm:*)
  - Bash(uv:*)
  - TodoWrite
  - Read
  - Glob
  - Write
---

# E2E Test - End-to-End Testing with Options

## Overview

Run end-to-end tests with advanced options including test selection, failure debugging, screenshots/videos, and detailed reporting. Intelligently handles test failures and provides actionable debugging information.

## Arguments

Parse optional arguments from user input:

- **Test pattern:** Specific test(s) to run (e.g., "test_workflow", "TestAuth")
- **--debug:** Enable verbose output with full tracebacks
- **--failed-only:** Only run tests that failed in last run
- **--capture-screenshots:** Capture screenshots on failure (for UI tests)
- **--parallel N:** Run tests in parallel with N workers

## Workflow

### 1. Detect Test Framework and Setup

**Python/Pytest:**
- Look for `tests/e2e/` directory
- Check `pyproject.toml` for pytest configuration
- Test command base: `pytest tests/e2e/`

**Node/Jest:**
- Look for E2E test files (`*.e2e.js`, `*.e2e.ts`)
- Check `package.json` for E2E test script
- Test command base: `npm run test:e2e`

**Playwright:**
- Look for `playwright.config.ts`
- Test command: `npx playwright test`

### 2. Build Test Command

Based on arguments, construct command:

```bash
# Basic
pytest tests/e2e/ -v

# With pattern
pytest tests/e2e/ -v -k "test_workflow"

# Debug mode
pytest tests/e2e/ -v --tb=long -s

# Failed only
pytest tests/e2e/ -v --lf

# Parallel
pytest tests/e2e/ -v -n 4
```

### 3. Run Tests

Create TodoWrite list:
1. Discover E2E tests
2. Execute test suite
3. Parse results
4. Generate report

For each step:
1. Mark as `in_progress`
2. Execute
3. Capture output
4. Mark as `completed`

### 4. Parse Test Results

Extract from output:
- **Total tests:** Count discovered
- **Passed:** Green/success count
- **Failed:** Red/failure count
- **Skipped:** Yellow/skip count
- **Duration:** Total execution time
- **Failures:** Test names and errors

### 5. Generate Detailed Report

**On Success:**
```
E2E Tests: All Passed ✓

Tests run: 14
Duration: 8.3s
Average: 0.59s per test

Slowest tests:
  test_complete_workflow: 2.1s
  test_auth_flow: 1.8s
```

**On Failure:**
```
E2E Tests: Failed ✗

Results:
  Passed: 13/14 (92.9%)
  Failed: 1
  Duration: 8.7s

Failed Tests:

1. tests/e2e/test_mcp_api.py::TestWorkflow::test_complete_workflow
   Location: tests/e2e/test_mcp_api.py:145
   Error: AssertionError: Expected 'completed', got 'pending'

   Traceback (last line):
     assert result["status"] == "completed"

   Suggestion: Check workflow state machine transitions

Next Steps:
  1. Fix the assertion in test_complete_workflow
  2. Re-run: pytest tests/e2e/test_mcp_api.py::TestWorkflow::test_complete_workflow -v
```

### 6. Debug Mode Features

When `--debug` is enabled:

1. **Full tracebacks:** Show complete stack traces
2. **Print statements:** Don't capture stdout/stderr
3. **Breakpoint support:** Allow pdb debugging
4. **Timing details:** Show per-test timing
5. **Setup/teardown logs:** Show fixture execution

Command additions:
```bash
pytest tests/e2e/ -v --tb=long -s -vv
```

### 7. Failed-Only Mode

When `--failed-only` is enabled:

1. Read pytest cache (`.pytest_cache/`)
2. Extract failed test IDs from last run
3. Run only those tests
4. Report if re-run fixes issues

This enables fast iteration on failures:
```bash
# First run (has failures)
pytest tests/e2e/ -v

# Fix the code

# Re-run only failures
pytest tests/e2e/ -v --lf
```

### 8. Integration with Project Type

**For API Projects:**
- Detect API testing (httpx, requests, aiohttp imports)
- Report API endpoint coverage
- Suggest adding tests for uncovered endpoints

**For UI Projects:**
- Detect UI testing (Playwright, Selenium imports)
- Offer to capture screenshots on failure
- Suggest visual regression testing

## Error Handling

**No E2E tests found:**
```
No E2E tests found.

Searched locations:
  - tests/e2e/
  - e2e/
  - **/*.e2e.{js,ts,py}

To create E2E tests, see: [link to E2E setup guide]
```

**Test framework not installed:**
```
Error: pytest not found

Install with:
  uv add --dev pytest pytest-asyncio
```

**Tests crash/timeout:**
```
Error: Tests timed out after 60s

This usually means:
  - Infinite loop in test
  - Deadlock in async code
  - Server not starting

Debug: Run with --debug flag for more details
```

## Examples

### Run All E2E Tests
```
User: "run e2e tests"
→ pytest tests/e2e/ -v
```

### Run Specific Test
```
User: "run e2e test for workflow"
→ pytest tests/e2e/ -v -k "workflow"
```

### Debug Failed Test
```
User: "run e2e tests in debug mode"
→ pytest tests/e2e/ -v --tb=long -s
```

### Re-run Failures
```
User: "run only failed e2e tests"
→ pytest tests/e2e/ -v --lf
```

### Parallel Execution
```
User: "run e2e tests in parallel"
→ pytest tests/e2e/ -v -n auto
```

## Best Practices

1. **Always run E2E tests before committing** (especially for API changes)
2. **Keep E2E tests fast** (<10s total is ideal, <30s acceptable)
3. **Use fixtures for setup/teardown** (don't duplicate setup code)
4. **Test happy paths and critical errors** (not every edge case)
5. **Mock external services** (E2E tests should be deterministic)

## Output to User

After completion, tell the user:
1. Test results summary
2. Pass/fail status
3. If failed: specific failures with suggestions
4. Next steps (re-run command or fix suggestions)
5. If all passed: confirmation that E2E validation is complete
