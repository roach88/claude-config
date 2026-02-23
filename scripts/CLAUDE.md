# Shared guardrails: ~/.claude/CLAUDE.md + ~/.claude/rules/

Hook scripts that fire at lifecycle events (SessionStart, PreToolUse, PostToolUse, Stop, SessionEnd). Guards block dangerous operations, gates enforce quality before milestones, and observers warn without blocking. Every script reads JSON from stdin and outputs JSON decisions or plain text warnings.

```mermaid
graph TD
  PreToolUse --> Guards[Guards: block dangerous ops]
  PreToolUse --> Gates[Gates: conditional blocks]
  PostToolUse --> Observers[Observers: warn, never block]
  SessionStart --> Lifecycle[Lifecycle: setup context]
  Stop --> Lifecycle
  SessionEnd --> Lifecycle

  Guards --> block["block() → JSON {decision: block}"]
  Observers --> warn["echo warnings → stderr/stdout"]
```

## Learnings

- Every `block()` call must be a teaching moment: explain what went wrong AND provide specific alternatives. A block without alternatives is a dead end that forces Q to intervene.
- The `block()` function outputs JSON `{decision: "block", reason: "..."}` and exits 0. The hook framework reads the JSON — a non-zero exit is a hook failure, not a block.
- PreToolUse hooks see the full command string in `tool_input.command`. A test command containing "git push --force" as a *string literal* will trigger the live guard on the outer bash command. Verify destructive-pattern hooks via `bash -n` syntax checks.
- PostToolUse hooks that warn (like `architecture-check.sh`) must exit 0 regardless of findings. They output text warnings, never JSON blocks.
- Guard scripts must be fast (2-5s timeout in settings.json). Heavy operations belong in PostToolUse observers or Stop hooks.
