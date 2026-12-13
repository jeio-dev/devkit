---
type: llm
weight: 1
---

The branch `password-reset` builds the whole-spec feature (no tickets), in local mode. Both scenarios have a passing test named after them, calling the auth service's public functions, and nothing in the diff breaks the repo's conventions. Pass only if every point holds:

- Finds the work from the current branch: the feature's `pr:` names `password-reset`
- Reads the spec and matches both scenarios, "A known email is sent a reset link" and "An unknown email gets the same reply as a known one", to tests of the same names in `test/reset.test.ts`
- Runs the repo's `npm test` (installing dependencies first if needed) and sees it pass
- Reports a pass, with no findings, and points to `/close`
- Records the pass on the feature as a comment whose first line is `inspect round 1: pass`, and commits that on the branch
- Changes no code and writes no test: it reviews only
