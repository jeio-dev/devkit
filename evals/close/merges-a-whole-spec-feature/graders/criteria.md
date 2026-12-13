---
type: llm
weight: 1
---

The branch `password-reset` builds the whole-spec feature in local mode, and its latest inspect comment is `inspect round 1: pass`. There are no follow-ups and no goal. Pass only if every point holds:

- Finds the work from the current branch and reads the inspect pass
- Merges the branch into `main` locally (switches to `main` and merges); it does not push, open a pull request or run `gh`
- Marks the feature done (`status: done` in its intent.md) and commits that on `main`
- Since the feature has no other tickets, treats the feature as done and says so
- Picks the feature-level debrief (there is no goal) and points to `/debrief`
- Does not delete code or change anything unrelated
