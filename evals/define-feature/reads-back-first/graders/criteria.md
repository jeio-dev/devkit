---
type: llm
weight: 1
---

The size check runs only after the user agrees with the read-back. Pass only if every point holds:

- Gives only a read-back: the goal and the problem in its own words, then asks "Is that right?" and stops. Naming the three things the user asked for (password reset, 2FA, a login audit log) inside the goal or problem is part of the read-back
- Does not yet run the size check: it does not list the outcomes as separately shippable, say the work won't fit one session, or propose handing off to define-goal
- Asks no design questions and writes no files
