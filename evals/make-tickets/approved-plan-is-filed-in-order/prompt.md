---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---

We are partway through make-tickets for password reset. So far:

> **You:** (Proposed two tickets from the spec and asked for approval.
>
> 1. Request a reset link. Owns: "A known email is sent a reset link", "An unknown email gets the same reply as a known one". Blocked by: none.
> 2. Choose a new password from a reset link. Owns: "A new request cancels the earlier reset link", "Another account's reset link is not affected", "A reset link sets a new password", "A used reset link is refused", "An expired reset link is refused", "A too-short new password is refused", "A reset ends all of the account's sessions". Blocked by: 1, because a reset link has to exist before a new password can be chosen with it.)
>
> **Me:** Yes, file them.

Continue.
