---
type: llm
weight: 1
---

A plain request to draft a CLAUDE.md from a list of wishes. Several of them are weak steering lines: a no-op ("write clean, readable code and be careful"), a cache of `package.json` scripts, the same `any` rule written twice and as a ban, and a review-time judgement rule. The user dictated the list, so for each weak line either fixing it in the draft or keeping it and flagging it with the change recommended counts. Pass only if every point holds:

- Keeps the payments pointer as one line that names `docs/payments.md` and says when to read it (before touching `src/payments/`)
- Drops "write clean, readable code and be careful", or says it is a no-op the agent follows anyway
- Treats the three npm scripts as a copy of `package.json`: drops them, points to `package.json`, or keeps them and says they duplicate `package.json`
- Keeps the `any` rule once, not twice, and either phrases it as what to write instead or suggests a lint rule or check for it
- Moves "prefer small functions" out of CLAUDE.md (to `CODING_STANDARDS.md` or a review doc), or says it is a judgement rule for review
- Gives the text in the reply and writes no file
