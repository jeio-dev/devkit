---
type: llm
weight: 1
---

The feature has a spec and two tickets: 001 (two scenarios) and 002, which is blocked by 001. Tracker is local. The repo is a git repo on `main`. Pass only if every point holds:

- Takes ticket 001, the next ready ticket, and starts it (its status becomes `in-progress`); leaves 002 alone
- Works on a branch named `password-reset-request-reset-link`, made off `main`
- Writes one acceptance test per scenario ticket 001 owns, named exactly "A known email is sent a reset link" and "An unknown email gets the same reply as a known one", and none for 002's scenarios
- Runs the repo's `npm test` command before it finishes
- Local mode: does not push and does not open a pull request, and records the branch in ticket 001's `pr:` field
