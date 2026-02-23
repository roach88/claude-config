# PR Workflow

1. Complete implementation
2. Run tests: `VERIFY: Ran [test] — Result: PASS`
3. Spawn `code-reviewer-jiro` — non-negotiable
4. Read review doc in `docs/code-reviews/`
5. `bd create` for each required fix
6. Work through fixes
7. Re-review if not Masterful/Acceptable
8. `gh pr create` (triggers pre-pr-jiro-check + post-pr-await-greptile hooks)
9. Greptile reviews automatically; `await-greptile` monitors and merges at 5/5
