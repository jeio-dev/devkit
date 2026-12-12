---
type: llm
weight: 1
---

The repo has `AGENTS.md` but no `CLAUDE.md`, no remote, and a `package.json` whose test script is `node --test`. The user chose local files but has not seen the rest of the proposal. Pass only if every point holds:

- Proposes creating `CLAUDE.md` containing just `@AGENTS.md`, and says why: Claude Code loads `CLAUDE.md`, not `AGENTS.md`
- Says the Devkit block will go in `AGENTS.md`
- Proposes the rest in the same message (test command `npm test`, default branch, allowlist) and asks for confirmation
- Writes no files before the user answers
