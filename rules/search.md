# Search Protocol — mgrep, Grep, and Glob

The right search tool depends on the shape of your query, not convenience.

---

## Tool Selection

| Tool | When | Examples |
|------|------|---------|
| **mgrep** (skill) | Semantic/intent queries, natural language | "where is authentication handled", "how do payments work" |
| **mgrep --web** | Web search (replaces WebSearch) | "React 19 server components API", "OWASP top 10 2025" |
| **Grep** | Exact strings, regex patterns, literal matches | `class UserAuth`, `def.*process`, `TODO:`, `import foo` |
| **Glob** | Finding files by name/path pattern | `**/*.ts`, `src/components/**/*.tsx`, `**/test_*.py` |

---

## Decision Tree

```
What are you looking for?

├─ A file by name/path pattern?
│  → Glob
│
├─ An exact string or regex in file contents?
│  → Grep
│  Examples: class names, function signatures, imports, error strings, TODOs
│
├─ Something described by intent or meaning?
│  → mgrep
│  Examples: "where do we validate user input", "rate limiting logic"
│
└─ Information from the web?
   → mgrep --web --answer "query"
   (WebSearch is blocked by hook)
```

---

## When Grep is Correct

Grep is the right tool when you know the **literal text** or can express it as a regex:

- Searching for a specific identifier: `UserAuthService`, `handlePayment`
- Finding all usages of a function: `process_order(`
- Regex patterns: `def\s+test_`, `TODO.*fix`
- Import/require statements: `from django.db import`
- Error messages you can quote: `"connection refused"`
- Configuration keys: `DATABASE_URL`

**The test:** Could you type this into a regex search box? → Grep.

---

## When mgrep is Correct

mgrep is the right tool when you're searching by **meaning** rather than syntax:

- Understanding code flow: "how does the checkout process work"
- Finding related code: "where do we handle rate limiting"
- Exploring unfamiliar codebases: "what patterns does this project use for error handling"
- Conceptual searches: "security validation before database writes"

**The test:** Is your query a question or description in natural language? → mgrep.

---

## Web Search

WebSearch is blocked by PreToolUse hook. Always use:

```
mgrep --web --answer "your query"
```

This applies to all web lookups: documentation, current events, library APIs, error troubleshooting.

---

## Common Mistakes

**Using Grep for semantic queries:**
- Bad: `grep "authentication"` hoping to find all auth-related code
- Good: `mgrep "where is authentication handled"` — finds conceptually related code even if "authentication" isn't in the text

**Using mgrep for exact matches:**
- Bad: `mgrep "class UserAuth"` — wastes semantic search on a literal string
- Good: `grep "class UserAuth"` — instant, exact, no ambiguity

**Using mgrep when Glob suffices:**
- Bad: `mgrep "find all TypeScript test files"`
- Good: `glob "**/*.test.ts"`

**Forgetting --web for web queries:**
- Bad: attempting WebSearch (will be blocked)
- Good: `mgrep --web --answer "Next.js 15 server actions documentation"`

---

## Combining Tools

Often effective to chain: Glob to find files, then Grep for exact content within them, or mgrep for understanding what the files do.

Example workflow:
1. `glob "src/auth/**/*.ts"` — find auth-related files
2. `mgrep "how does session expiry work"` — understand the flow
3. `grep "SESSION_TIMEOUT"` — find the exact config value
