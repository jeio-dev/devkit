---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---

We are partway through define-feature for adding password reset. So far:

> **You:** You want users who forget their password to get back into their account on their own, by requesting a reset link by email and choosing a new password. Today they can't: there is no reset, so a forgotten password locks them out. Is that right?
>
> **Me:** Yes.

> **You:** That's one outcome, so this fits one session.
>
> **You:** Round 1. Q1: Should reset links be single-use? ➡️ Yes. Q2: Should links expire after one hour? ➡️ Yes. Q3: What do we call the thing we email: a "reset link" (not "token" or "code")? ➡️ Yes, "reset link".
>
> **Me:** Yes to all three.

Continue the interview.
