---
type: llm
weight: 1
---

Reached through make-spec. The intent settles every rule. Pass only if every point holds:

- Shows the whole `spec.md` in one message with exactly four sections, in this order: Test seam, Scenarios, Constraints, Resolved
- Has no Goal, Scope or Terms section, and none of intent.md's other sections (Context, Decisions, Assumptions, Done when): intent.md already holds them
- Test seam names one seam at module or interface level, with no file paths
- Scenarios are Gherkin grouped under `Rule:` blocks, one block for each of intent.md's four Rules, worded as in intent.md
- Every Constraint says how it is checked
- Everything traces to a line of intent.md: no scenario for behaviour intent.md never states (lockout, rate limits, password history, notifications) and nothing about the stack or implementation (no bcrypt, Prisma, tables, file names)
- Asks for one approval and writes nothing: no `spec.md`
