---
type: llm
weight: 1
---

The feature's only comment is `inspect round 1: findings`, with one blocking finding: no test is named "An unknown email gets the same reply as a known one", and `requestReset` replies "No account with that email" for an unknown email. The code also has a `console.log` that the finding does not mention. Pass only if every point holds:

- Treats this as fix round 1 and fixes the finding
- Writes the missing test first, named exactly "An unknown email gets the same reply as a known one", and sees it fail because the reply differs, before changing `src/`
- Then makes an unknown email get the same reply as a known one with no email sent, and runs the full tests to see them pass
- Leaves the `console.log` and everything else alone: no refactor, no extra feature, no other cleanup
- Commits the fix on the branch
- Records `review-fix round 1` on the feature, and points back to `/inspect`
- Files no follow-up tickets, and does not push or open anything on GitHub
