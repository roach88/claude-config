---
name: verify
description: Run all test suites (unit, integration, E2E) for a project and report results. Automatically detects project type and runs appropriate test commands. Use when user asks to "verify tests", "run tests", "check tests", or before completing work that requires test validation.
context: fork
agent: general-purpose
model: haiku
allowed-tools:
  - Bash(pytest:*)
  - Bash(npm:test*)
  - Bash(uv:run*)
  - Bash(python:*)
  - Bash(node:*)
  - TodoWrite
  - Read
  - Glob
---

# Verify - Run All Tests

## Overview

Automatically detects project type and runs all test suites (unit, integration, E2E) in the appropriate order. Reports pass/fail status and provides actionable failure information.

## Workflow

### 1. Detect Project Type

Check for project configuration files to determine test framework:

**Python Projects:**
- Look for `pyproject.toml` or `pytest.ini`
- Test command: `pytest` or `uv run pytest`

**Node/JavaScript Projects:**
- Look for `package.json`
- Test command: `npm test` or `yarn test`

**Multiple Test Suites:**
Check for organized test directories:
- `tests/unit/`
- `tests/integration/`
- `tests/e2e/`

### 2. Run Tests in Order

Create TodoWrite list with test suites to run:
1. Unit tests (fastest, run first)
2. Integration tests (medium speed)
3. E2E tests (slowest, run last)

For each test suite:
1. Mark todo as `in_progress`
2. Run test command with appropriate flags:
   - `-v` for verbose output
   - `--tb=short` for concise tracebacks
   - Continue on failure to get full picture
3. Capture output and parse results
4. Mark todo as `completed`

### 3. Report Results

After all tests complete, report:
- **Summary:** Total tests run, passed, failed, skipped
- **Status:** Overall pass/fail
- **Failures:** If any tests failed, show:
  - Test name and location
  - Failure reason
  - Relevant error message (not full traceback)
- **Recommendations:** Next steps to fix failures

### 4. Exit Status

Return appropriate status:
- **All tests passed:** Success message
- **Some tests failed:** Failure count and summary
- **Tests couldn't run:** Error message with reason

## Examples

### Python Project with Pytest

```bash
# Detect: pyproject.toml exists with pytest config
pytest tests/unit/ -v --tb=short
pytest tests/integration/ -v --tb=short
pytest tests/e2e/ -v --tb=short
```

### Node Project

```bash
# Detect: package.json with test script
npm test
```

### Selective Testing

If user specifies a subset:
- "verify unit tests" → Run only unit tests
- "verify e2e" → Run only E2E tests
- "verify tests in src/api" → Run tests matching path

## Error Handling

**No tests found:**
- Report clearly that no tests were discovered
- Suggest creating tests if none exist

**Test command not found:**
- Report missing test framework
- Suggest installation command

**Tests fail:**
- Don't stop on first failure
- Run all test suites
- Report comprehensive failure summary

## Output Format

```
Running test verification...

✓ Unit tests (45/45 passed in 2.1s)
✓ Integration tests (12/12 passed in 5.4s)
✗ E2E tests (13/14 passed, 1 failed in 8.7s)

Failed tests:
  tests/e2e/test_workflow.py::test_complete_workflow
    AssertionError: Expected status 'completed', got 'pending'

Summary: 70/71 tests passed (98.6%)
Status: FAILED

Recommendation: Fix the workflow status assertion in test_complete_workflow
```
