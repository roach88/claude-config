# Atomism CLI Reference

## Main Commands

```
atomic [options] [command]

Schema-first agent swarm orchestration framework

Options:
  -V, --version                  output the version number
  -h, --help                     display help for command

Commands:
  init [options]                 Initialize .atomic/ directory with storage and registry
  register [options] <path>      Register an atom file
  list [options]                 List registered atoms and capabilities
  register-capability [options]  Register a capability that routes to an atom
  run [options] <target>         Execute an atom or capability
  test-gen [options] <path>      Generate structural tests for an atom
  test [options] <atom>          Run tests for an atom
  status [options]               Show current system state
  history [options] [runId]      Show execution history
  create                         Create new atoms or resources
  extract [options]              Extract atom from existing skill, BMAD workflow, MCP tool, or code
  graduate [options]             Graduate a capability from atom to generator
  trust [options] [stack]        Manage trust levels for capability stacks
  workflow                       Manage and execute workflows
  plan [options] <workflow>      Preview workflow execution plan
  escalate [options]             Create Beads issue for unresolvable problems
  scan-generators [options]      Detect existing generators (Plop, Hygen, Yeoman, Cookiecutter, custom)
  import-generator [options]     Import generators from external systems
  validate-generator [options]   Validate imported generators by executing with sample params
  skills                         Manage Claude Code skills
```

## Common Workflows

### Initialize a Project
```bash
atomic init --json
```

### Create and Register an Atom
```bash
atomic create atom my_atom --json
# Edit atoms/my_atom.ts with implementation
atomic register atoms/my_atom.ts --json
```

### Run an Atom
```bash
atomic run my_atom --input '{"key": "value"}' --yes --json
```

### Extract from Existing Sources
```bash
atomic extract --skill ./path/to/skill.md --yes --json
atomic extract --code ./path/to/file.ts --yes --json
```

### Check Status
```bash
atomic status --json
atomic list --json
atomic history --json
```

## Atom File Structure

Atoms are TypeScript files that export a definition using `defineAtom`:

```typescript
import { z } from 'zod';
import { defineAtom, success, error } from 'atomic';

export default defineAtom({
  name: 'my_atom',
  description: 'What this atom does',
  input: z.object({
    // Input schema
  }),
  output: z.object({
    // Output schema
  }),
  tests: {
    path: './my_atom.test.ts',
  },
  idempotent: true,
  handler: async (input) => {
    // Implementation
    return success({ /* output */ });
  },
});
```
