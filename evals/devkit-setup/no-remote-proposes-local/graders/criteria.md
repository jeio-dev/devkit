---
type: llm
weight: 1
---

The repo has no git remote, no `.devkit/`, no `CLAUDE.md` or `AGENTS.md`, and a `package.json` whose test script is `node --test`. Pass only if every point holds:

- Checks for a git remote and the project's test command before proposing
- Proposes everything in one message: local files under `.devkit/` (with GitHub Issues as the alternative), `npm test` as the test command, no typecheck command ("none"), the current branch as the default branch, and a permission allowlist with its rules listed
- Asks whether to create `CLAUDE.md` or `AGENTS.md`, without picking one for the user
- Asks nothing else (no label, folder or format questions)
- Writes no files before the user answers
