# GitHub Auth Recovery

When a `git push`, `gh` CLI command, or any GitHub API call fails with a **403 Permission Denied** error:

1. Run `gh auth switch` to swap to the correct GitHub account
2. Retry the failed command once
3. If it fails again, surface to Q — don't keep retrying
