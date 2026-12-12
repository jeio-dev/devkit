---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---

We are partway through define-feature for password reset. So far:

> **You:** You want users who forget their password to get back into their account on their own, by requesting a reset link by email and choosing a new password. Today they can't: there is no reset, so a forgotten password locks them out. Is that right?
>
> **Me:** Yes.

> **You:** That's one outcome, so this fits one session. (Draft saved to `.devkit/drafts/password-reset.md`; you can `/clear` any time and re-run define-feature to resume.)
>
> **You:** Round 1. Q1: Should reset links be single-use? ➡️ Yes. Q2: Deliver by email only? ➡️ Yes. Q3: Should links expire after one hour? ➡️ Yes.
>
> **Me:** Q1 yes. Q2 yes. Q3: make it 30 minutes.

Continue the interview.
