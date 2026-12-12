---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---

We are partway through define-feature for password reset. So far:

> **You:** You want users who forget their password to get back into their account on their own, by requesting a reset link by email and choosing a new password. Today they can't: there is no reset, so a forgotten password locks them out. Is that right?
>
> **Me:** Yes.

> **You:** That's one outcome, so this fits one session.
>
> **You:** (Rounds 1–3 settled: a **reset link** is emailed, single-use, and expires after 30 minutes; a used or expired link shows one "link no longer valid" page; requesting a new link cancels any earlier unused one; a reset ends the account's other sessions; unknown emails get the same "check your inbox" reply as known ones. Assumption: the reset page lives at /reset. Done when: an integration test shows a second request makes the first link fail, and a reset signs out the account's other sessions.)
>
> **Me:** Yes, we're aligned. That's everything.
>
> **You:** (Shows the full intent.md for password reset and a new **Reset link** glossary entry, and asks for approval.)
>
> **Me:** Make the expiry 15 minutes instead of 30, then go ahead.

Continue.
