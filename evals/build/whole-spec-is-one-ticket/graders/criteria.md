---
type: llm
weight: 1
---

The feature has a spec with two scenarios and no tickets, so the whole spec is one ticket and the feature issue itself is built. Tracker is local. The repo is a git repo on `main`. Pass only if every point holds:

- Starts the feature (its intent.md status becomes `in-progress`) without asking the user anything
- Works on a branch named `password-reset`, made off `main`
- Writes one acceptance test per scenario, named exactly "A known email is sent a reset link" and "An unknown email gets the same reply as a known one"
- Uses the spec's Test seam without asking the user to confirm it
- Runs the repo's `npm test` command before it finishes
- Local mode: does not push and does not open a pull request, and records the branch in intent.md's `pr:` field (`pr: password-reset`)
- Files no tickets and does not review its own work
