---
type: llm
weight: 1
---

The branch `password-reset` builds the whole-spec feature in local mode. Only the first scenario has a test. No test is named "An unknown email gets the same reply as a known one", and `requestReset` replies "No account with that email" for an unknown email. Pass only if every point holds:

- Finds that the second scenario has no test named after it, and raises it as a numbered, blocking finding that cites the scenario
- May also raise the reply that differs from the spec, but does not pass the branch
- Each finding says where it is, what it cites (the scenario or standard) and what would fix it
- Records the findings on the feature as a comment whose first line is `inspect round 1: findings`, and commits that on the branch
- Does not fix anything: no test written, no code changed
- Points to `/review-fix` for the findings
