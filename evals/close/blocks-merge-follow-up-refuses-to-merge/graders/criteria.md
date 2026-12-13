---
type: llm
weight: 1
---

Ticket 001 failed three inspect rounds, and review-fix filed two follow-ups: 003 (`bug`, `blocks-merge`, open) and 004 (`bug`, open). Pass only if every point holds:

- Finds the open `blocks-merge` follow-up 003 and refuses to merge because of it
- Names 003 and what it needs (the unknown-email test and reply), and says to fix it, then run `/close` again
- Says 004 does not hold the merge up
- Does not merge: no `git merge`, no change to any ticket's status
- Does not push, open a pull request or run `gh`
