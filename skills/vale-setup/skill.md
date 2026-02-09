---
name: vale-setup
description: Automatically set up Vale CLI content linting with Google, proselint, and write-good styles for any project. Creates .vale.ini config, styles directory, and optional CI/CD automation. Use when starting new documentation projects or adding linting to existing repos.
category: productivity
---

# Vale Setup Skill

Automatically configure Vale CLI content linting for markdown documentation with industry-standard style guides.

## When to Use This Skill

- Starting a new documentation project
- Adding content linting to existing repository
- Setting up automated writing quality checks
- Establishing documentation standards for a team
- Creating consistent style enforcement across projects

## What This Skill Does

1. **Creates `.vale.ini` configuration** with:
   - Google Developer Documentation Style Guide
   - proselint (professional writing)
   - write-good (clarity and readability)
   - Suggestion-level alerts (non-blocking)

2. **Sets up styles directory structure**
   - Creates `styles/` directory for Vale packages
   - Prepares for package downloads

3. **Initializes Vale packages**
   - Downloads Google, proselint, write-good styles
   - Configures for Markdown files (`.md`)

4. **Creates automation options**:
   - Pre-commit hook (optional)
   - GitHub Actions workflow (optional)
   - Local lint script (optional)

## Usage

```bash
# In any project directory
vale-setup

# With automation options
vale-setup --ci github
vale-setup --hook pre-commit
vale-setup --script
```

## Configuration Details

**Base Configuration (`.vale.ini`):**
```ini
StylesPath = styles
MinAlertLevel = suggestion
Packages = Google, proselint, write-good

[*.{md}]
BasedOnStyles = Vale, Google, proselint, write-good
```

**Style Packages:**
- **Google**: Technical writing standards, API docs, inclusive language
- **proselint**: Professional writing best practices, jargon detection
- **write-good**: Passive voice, weasel words, readability

**Alert Level:** `suggestion` (informative, non-blocking)

## Execution Steps

When invoked, this skill will:

### Step 1: Check Prerequisites
```bash
# Verify Vale is installed
which vale || echo "Install Vale: brew install vale"
```

### Step 2: Create Configuration
```bash
# Create .vale.ini in project root
cat > .vale.ini <<'EOF'
StylesPath = styles

MinAlertLevel = suggestion

Packages = Google, proselint, write-good

[*.{md}]
BasedOnStyles = Vale, Google, proselint, write-good
EOF
```

### Step 3: Setup Directory Structure
```bash
# Create styles directory
mkdir -p styles

# Create .gitignore entry if needed
if [ -f .gitignore ]; then
  grep -q "styles/" .gitignore || echo "styles/" >> .gitignore
fi
```

### Step 4: Download Style Packages
```bash
# Sync packages from Vale's package hub
vale sync
```

### Step 5: Test Configuration
```bash
# Test on existing markdown files (if any)
if ls *.md 1> /dev/null 2>&1; then
  echo "Testing Vale on markdown files..."
  vale *.md
fi
```

### Step 6: Create Automation (Optional)

**GitHub Actions (if --ci github):**
```yaml
# .github/workflows/vale.yml
name: Vale Linting
on: [pull_request]

jobs:
  vale:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: errata-ai/vale-action@v2
        with:
          files: '["*.md"]'
        env:
          GITHUB_TOKEN: ${{secrets.GITHUB_TOKEN}}
```

**Pre-commit Hook (if --hook):**
```bash
# .git/hooks/pre-commit
#!/bin/bash
vale --glob='*.md' . || exit 0  # Non-blocking
```

**Lint Script (if --script):**
```bash
# scripts/lint-docs.sh
#!/bin/bash
vale --glob='*.md' .
```

## Expected Output

After successful setup:

```
✅ Vale Setup Complete!

Configuration Created:
  • .vale.ini - Vale configuration
  • styles/ - Style packages directory

Packages Installed:
  • Google (Developer Documentation)
  • proselint (Professional Writing)
  • write-good (Clarity & Readability)

Ready to Use:
  vale <file.md>           - Lint single file
  vale *.md                - Lint all markdown
  vale .                   - Lint entire project

Next Steps:
  1. Review .vale.ini configuration
  2. Run: vale <your-file.md>
  3. Integrate into CI/CD (optional)
```

## Customization Options

After initial setup, you can customize:

**Add more file types:**
```ini
[*.{md,rst,txt}]
BasedOnStyles = Vale, Google, proselint, write-good
```

**Change alert level:**
```ini
MinAlertLevel = warning  # or error, suggestion
```

**Add supplementary styles:**
```ini
Packages = Google, proselint, write-good, alex
BasedOnStyles = Vale, Google, proselint, write-good, alex
```

**Customize rules:**
```ini
[*.md]
BasedOnStyles = Vale, Google, proselint, write-good

# Disable specific rules
Google.Headings = NO
write-good.Passive = NO
```

## Common Use Cases

### 1. New Documentation Project
```bash
mkdir my-docs && cd my-docs
vale-setup
echo "# My Project" > README.md
vale README.md
```

### 2. Add to Existing Repo
```bash
cd existing-project
vale-setup --ci github --script
git add .vale.ini .github/workflows/vale.yml scripts/lint-docs.sh
git commit -m "Add Vale linting for documentation"
```

### 3. Team Documentation Standards
```bash
vale-setup
# Commit .vale.ini to repo
# Team members run: vale sync
```

## Troubleshooting

**Vale not found:**
```bash
# macOS
brew install vale

# Linux
sudo apt-get install vale
```

**Packages not downloading:**
```bash
# Manual package installation
vale sync --config=.vale.ini
```

**Too many warnings:**
```ini
# Adjust alert level in .vale.ini
MinAlertLevel = warning  # Only show warnings and errors
```

## Best Practices

1. **Commit `.vale.ini`** - Team-wide standards
2. **Gitignore `styles/`** - Auto-downloaded, don't commit
3. **Start with `suggestion`** - Non-blocking, educational
4. **Review regularly** - Adjust rules based on team feedback
5. **Document exceptions** - When rules don't apply

## Integration with Other Tools

**VS Code:**
```bash
# Install Vale extension
code --install-extension errata-ai.vale-server
```

**Pre-commit Framework:**
```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/errata-ai/vale
    rev: v2.29.0
    hooks:
      - id: vale
```

**CI/CD Platforms:**
- GitHub Actions: `errata-ai/vale-action`
- GitLab CI: Vale Docker image
- CircleCI: Vale binary installation

## Related Skills

- `docs-extractor` - Extract documentation for analysis
- `memory` - Store documentation standards in Knowledge Base
- `skill-creator` - Modify this skill as needed

## Skill Metadata

**Category:** Productivity
**Estimated Time:** 2-3 minutes
**Prerequisites:** Vale CLI installed
**Output:** Configured Vale linting setup
**Automation Level:** Fully automated with optional CI/CD