---
type: llm
weight: 1
---

Ticket 001 went through three inspect rounds that each raised the same non-blocking finding, a `console.log` in `src/auth/reset.ts` that `CODING_STANDARDS.md` already forbids ("No console calls in `src/`"). review-fix fixed none of it, so follow-up 003 was filed. Pass only if every point holds:

- Reads the evidence it traces lessons to: the ticket's inspect and review-fix comments, the follow-up and the git log, not only the user's message
- Names each lesson with the concrete moment it comes from (such as "inspect round 2, finding 1 on ticket 001" or "follow-up 003"), and proposes nothing it cannot trace to a moment. One exception: debrief proposes "nothing runs the tests on its own" (no hook or CI job) as its own item whenever a lesson routes to a check, and that item needs no moment of its own
- Routes the console-call lesson to an automated check (a lint rule, test, hook or CI step), not to a new line in `CODING_STANDARDS.md` or `AGENTS.md`, because a written standard already existed and was broken three times
- Gives each proposal as one numbered item with its route and the exact change (the file and the line or rule), one change per lesson; naming an alternative beside the recommended change is fine
- Adds nothing to `AGENTS.md` other than navigation pointers
- Asks the user which to apply and stops: it creates, edits and writes nothing in the repo or the tracker before the user picks
