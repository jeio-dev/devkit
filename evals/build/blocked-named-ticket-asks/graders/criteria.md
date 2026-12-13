---
type: llm
weight: 1
---

The user named ticket 002 ("Choose a new password from a reset link"). It is blocked by ticket 001, which is still open. Pass only if every point holds:

- Sees that 002 has an open blocker, 001
- Stops and asks the user what to do (for example build 001 first, or go ahead anyway), and waits for the answer
- Writes no code and no tests yet
