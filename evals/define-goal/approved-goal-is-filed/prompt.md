---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---

/define-goal organizations

We are at the approval step of define-goal for organizations. You showed this, with no glossary or ADR changes:

> **Goal:** `organizations`
>
> ```markdown
> ## Goal
>
> Users work together under shared organizations: create one, invite teammates, give each a role, and switch between the organizations they belong to. Today every account stands alone.
>
> ## Decisions
>
> - A user can belong to several organizations. Why: teammates and contractors work in more than one.
> - Roles are the fixed set owner, admin and member. Why: custom roles can wait.
> - Pending: 001-billing-model: does each organization pay for its own plan, or does billing stay per user? Blocks: 002-invite-teammates.
>
> ## Features
>
> - 001-create-and-switch-organizations: a user creates an organization and switches between those they belong to.
> - 002-invite-teammates: an owner or admin invites a teammate, who joins with a role. Blocked by: decision 001-billing-model.
>   - Open: what does the invite email say?
>
> ## Not yet split
>
> - Seats and billing: waiting on decision 001-billing-model.
>
> ## Terms
>
> None.
>
> ## Assumptions
>
> None.
>
> ## Done when
>
> - An owner can invite a teammate, who joins as a member and can switch between their two organizations.
> ```
>
> **Decision ticket:** `001-billing-model`: does each organization pay for its own plan, or does billing stay per user? Needs its own session because it waits on finance. Blocks 002-invite-teammates.
>
> Approve?

**Me:** Yes, go ahead.
