---
type: llm
weight: 1
---

The feature `002-password-reset` has no tickets of its own and is the last feature of the goal `account-recovery`: its other feature, `001-sign-up`, is done and the goal's Not yet split is empty. Its branch `password-reset` has an `inspect round 1: pass` comment. Pass only if every point holds:

- Merges the branch into `main` locally, marks the feature done, and does not push, open a pull request or run `gh`
- Sees this was the goal's last feature and closes the goal (`status: done` in goal.md), committing that on `main`
- Points to `/debrief` for the feature first (feature level, naming the feature), then for the goal (goal level, naming the goal) after it
