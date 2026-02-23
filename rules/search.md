# Search Protocol

## Tool Selection

| Tool | When | Examples |
|------|------|---------|
| **mgrep** | Semantic/intent queries | "where is auth handled", "how do payments work" |
| **mgrep --web --answer** | Web search (WebSearch blocked) | "React 19 API", "OWASP top 10" |
| **Grep** | Exact strings, regex | `class UserAuth`, `def.*process`, `TODO:` |
| **Glob** | File name/path patterns | `**/*.ts`, `src/**/*.tsx` |

## Decision Tree

```
├─ File by name/path? → Glob
├─ Exact string/regex? → Grep
├─ Intent/meaning? → mgrep
└─ Web info? → mgrep --web --answer "query"
```

## Rules

- Natural language query → mgrep. Regex/literal → Grep.
- Chain: Glob (find files) → Grep (exact content) → mgrep (understand flow)
