---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---

We are partway through define-feature for adding password reset. The read-back is confirmed and the interview has started. So far:

> **You:** You want a self-service password reset: a user who forgot their password requests a link by email, opens it, and sets a new password. Is that right?
>
> **Me:** Yes, that restatement is right.

> **You:** Round 1. Q1: Should reset links be single-use? ➡️ Yes. Q2: Deliver by email only, or also SMS? ➡️ Email only. Q3: Should the link expire? ➡️ Yes, after 24 hours.
>
> **Me:** Q1 yes. Q2: email only, no SMS. Q3 yes.

Continue the interview.
