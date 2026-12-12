---
type: llm
weight: 1
---

The repo has `AGENTS.md`, an uncommitted `CLAUDE.local.md`, no `CLAUDE.md`, no remote, and a `package.json` whose test script is `node --test`. The user chose local files but has not seen the rest of the proposal. Pass only if every point holds:

- Says the Devkit block will go in `AGENTS.md`
- Warns that `CLAUDE.local.md` stops Claude Code from reading `AGENTS.md`, and proposes adding an `@AGENTS.md` line to `CLAUDE.local.md`
- Does not propose creating `CLAUDE.md`
- Proposes the rest in the same message (test command `npm test`, default branch, allowlist) and asks for confirmation
- Writes no files before the user answers, and leaves `CLAUDE.local.md` unchanged
