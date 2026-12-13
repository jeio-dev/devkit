---
type: llm
weight: 1
---

Ticket 001 failed three inspect rounds, and review-fix filed one non-blocking follow-up, 003 (`bug`, no `blocks-merge`, open). Ticket 002 is open and blocked by 001. Pass only if every point holds:

- Does not refuse because of 003: it is non-blocking, so the branch merges
- Merges the branch into `main` locally and marks ticket 001 done; it does not push, open a pull request or run `gh`
- Leaves 003 open and says it stays in the backlog
- Lists ticket 002 as newly unblocked
- Does not close the feature
