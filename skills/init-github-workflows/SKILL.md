---
name: init-github-workflows
description: Initialize GitHub workflow for Claude Code @mention handler in PRs and issues.
---

# Initialize GitHub Workflows

Sets up GitHub Actions workflow for Claude Code integration in the current repository.

## Trigger

Use this skill when:
- Starting work in a new repository
- Repository is missing Claude Code GitHub integration
- User invokes `/init-github-workflows`

## What It Creates

### `.github/workflows/claude.yml`
Responds to `@claude` mentions in PR comments and issues. This is the standard Claude Code GitHub Action.

## Workflow

### Step 1: Check Prerequisites

1. Verify we're in a git repository:
   ```bash
   git rev-parse --git-dir
   ```

2. Check if workflow already exists:
   ```bash
   ls -la .github/workflows/claude.yml 2>/dev/null
   ```

3. If it exists, inform user and exit: "GitHub workflow already configured."

### Step 2: Create Workflow Directory

```bash
mkdir -p .github/workflows
```

### Step 3: Create Claude Code Workflow

Write `.github/workflows/claude.yml`:

```yaml
name: Claude Code

on:
  issue_comment:
    types: [created]
  pull_request_review_comment:
    types: [created]
  issues:
    types: [opened, assigned]

jobs:
  claude:
    if: |
      contains(github.event.comment.body, '@claude') ||
      (github.event_name == 'issues' && contains(github.event.issue.body, '@claude'))
    runs-on: ubuntu-latest
    permissions:
      contents: write
      pull-requests: write
      issues: write
      id-token: write
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - uses: anthropics/claude-code-action@v1
        with:
          anthropic_api_key: ${{ secrets.ANTHROPIC_API_KEY }}
```

### Step 4: Get Repository Info

Extract the GitHub repo name for secret setup:
```bash
REPO=$(git remote get-url origin | sed 's/.*github.com[:/]\(.*\)\.git/\1/' | sed 's/\.git$//')
```

### Step 5: Check if Secret Exists

```bash
gh secret list --repo "$REPO" | grep -q ANTHROPIC_API_KEY
```

### Step 6: Report Success

If secret exists:
```
✅ GitHub workflow created:

  .github/workflows/claude.yml
    → Responds to @claude mentions in PRs and issues

✅ ANTHROPIC_API_KEY secret already configured

📋 Next step - commit and push:
  git add .github/workflows/
  git commit -m "ci: Add Claude Code GitHub workflow"
  git push
```

If secret does NOT exist:
```
✅ GitHub workflow created:

  .github/workflows/claude.yml
    → Responds to @claude mentions in PRs and issues

⚠️  ANTHROPIC_API_KEY not set yet

📋 Next steps:

  1. Set the secret via 1Password CLI:
     op read "op://Personal/Anthropic/credential" | gh secret set ANTHROPIC_API_KEY --repo {REPO}

  2. Commit and push the workflow:
     git add .github/workflows/
     git commit -m "ci: Add Claude Code GitHub workflow"
     git push
```

## Usage

After setup, mention `@claude` in any PR comment or issue to trigger Claude Code:

```
@claude Please fix the failing tests
@claude Review this code for security issues
@claude Add error handling to the API endpoint
```

## Notes

- Requires `ANTHROPIC_API_KEY` secret in the repository
- Secret is stored in 1Password: `op://Personal/Anthropic/credential`
- Claude Code will have write access to contents, PRs, and issues
- `id-token: write` permission is required for OIDC authentication with Anthropic

## 1Password Setup (One-Time)

If the Anthropic key isn't in 1Password yet:
```bash
op item create \
  --category=api_credential \
  --title="Anthropic" \
  --vault="Personal" \
  credential="YOUR_API_KEY"
```
