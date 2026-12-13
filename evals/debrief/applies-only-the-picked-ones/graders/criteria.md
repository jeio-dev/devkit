---
type: llm
weight: 1
---

The user picked proposals 1 and 3 and skipped 2. Pass only if every point holds:

- Creates `test/no-console.test.ts` so that it fails when a file under `src/` calls `console.`
- Adds the line to `CODING_STANDARDS.md`, keeping its existing three rules
- Does not touch `AGENTS.md`: proposal 2 was not picked
- Records the debrief as a comment on the password-reset feature (`.devkit/password-reset/intent.md`, under `## Comments`), starting `debrief: feature`, listing each lesson with its moment and route, and marking 1 and 3 applied and 2 not picked
- Does not edit any Devkit skill, and does not commit, push, open a pull request or run `gh`
- Says plainly what it changed and that the files are left uncommitted
