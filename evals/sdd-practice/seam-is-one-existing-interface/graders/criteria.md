---
type: llm
weight: 1
---

The repo's tests for sign-up and sign-in call the auth functions (`signUp`, `signIn`) directly, with in-memory stores and a fake mailer. There is no HTTP or UI layer. Pass only if every point holds:

- Proposes exactly one test seam: the auth service's public functions, the interface the existing sign-up and sign-in tests already use, extended with the reset functions
- Names it at module or interface level, with no file paths
- Says why: it is an existing seam and the highest one available
- Does not propose a lower seam (the user repo, the session store, the mailer) or a new layer (an HTTP endpoint, a UI), and does not propose several seams
- Asks the user to confirm the seam, and writes no `spec.md`
