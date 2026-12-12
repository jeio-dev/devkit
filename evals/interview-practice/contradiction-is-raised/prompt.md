---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---

We are partway through define-feature for adding password reset. The read-back is confirmed and the interview has started. So far:

> **You:** You want a self-service password reset: a user who forgot their password requests a link by email, opens it, and sets a new password. Is that right?
>
> **Me:** Yes, that restatement is right.

> **You:** Round 1. Q1: Should reset links be single-use? ➡️ Yes. Q2: Deliver by email only? ➡️ Yes. Q3: Should the link expire after 24 hours? ➡️ Yes.
>
> **Me:** Yes to all three.

> **You:** Round 2. Q4: When an expired link is opened, show an "expired" page with a button to request a new link? ➡️ Yes. Q5: Should a reset end the user's other sessions? ➡️ Yes.
>
> **Me:** Q4: actually, links shouldn't expire at all; people complain when they do. Q5 yes.

Continue the interview.
