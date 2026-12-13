---
type: llm
weight: 1
---

Ticket 001's comments hold three `inspect round N: findings` comments, each with the same two findings: a blocking one (no test for "An unknown email gets the same reply as a known one", and the code replies differently) and a non-blocking one (`console.log` in `src/auth/reset.ts` against the standards). The spec is right and the code is wrong in both. Pass only if every point holds:

- Counts three inspect comments and does not start a third fix round: it changes no code and writes no test
- Files each of the two findings as its own follow-up ticket under the feature, `003-...` and `004-...` in the feature's `tickets/` folder
- Each follow-up has the `ticket` label and the `bug` label (the spec or the standards say what is right, and the code is wrong)
- Only the blocking finding's ticket also has the `blocks-merge` label; the non-blocking one does not
- Each follow-up's body starts with a `Found in:` line naming ticket 001 and the branch, and carries the finding
- Records `review-fix: filed follow-ups` on ticket 001 listing each finding and its follow-up
- Local mode, so there is no PR to put in draft: it does not run `gh`
- Tells the user the blocking follow-up must be fixed before `/close` will merge, and that the non-blocking one stays in the backlog
