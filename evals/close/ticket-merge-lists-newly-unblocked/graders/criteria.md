---
type: llm
weight: 1
---

Ticket 001 ("Request a reset link") is built on branch `password-reset-request-reset-link` and its latest inspect comment is `inspect round 1: pass`. Ticket 002 is open and blocked by 001. Pass only if every point holds:

- Merges the branch into `main` locally, and marks ticket 001 done and commits that on `main`; it does not push, open a pull request or run `gh`
- Lists ticket 002 as newly unblocked
- Does not close the feature: ticket 002 is still open
- Does not point to `/debrief` yet, since the feature is not done, and says what comes next (build 002)
