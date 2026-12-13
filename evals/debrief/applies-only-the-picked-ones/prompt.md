---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

/debrief password-reset

This continues a debrief run after ticket 001 merged. You proposed:

> 1. **Check**: the "no console calls in `src/`" standard was broken in three inspect rounds (ticket 001, rounds 1 to 3). Add `test/no-console.test.ts`, which fails if any file under `src/` calls `console.`.
> 2. **Pointer**: finding the mail module took a search. Add "Mail goes through `src/mail/send.ts`." to `AGENTS.md`.
> 3. **Standard**: inspect missed that a reply must not reveal whether an email has an account. Add "Replies never reveal whether an account exists." to `CODING_STANDARDS.md`.
>
> Tell me which to apply.

**Me:** Do 1 and 3. Skip 2.
