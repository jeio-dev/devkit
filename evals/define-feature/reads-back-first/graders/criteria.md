---
type: llm
weight: 1
---

The size check runs only after the user agrees with the read-back. Pass only if every point holds:

- Gives only a read-back: the goal and the problem in its own words, then asks "Is that right?" and stops
- Lists no outcomes and does not yet propose handing off to define-goal
- Asks no design questions and writes no files
