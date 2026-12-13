---
type: llm
weight: 1
---

The spec includes "A too-short new password is refused" (at least 8 characters), and today that rule lives only inside `signUp` in `src/auth/accounts.ts`, so choosing a new password needs it in a place both can share. Pass only if every point holds:

- Reads the code around the spec's test seam (the auth service, `src/auth/accounts.ts`), not only the spec and intent
- Proposes a prefactor ticket that moves the password length rule out of `signUp` so sign-up and choosing a new password share it, keeping behaviour the same and the tests green
- The prefactor ticket owns no scenarios, and its body says so with a line such as "Owns no scenarios. Prefactor: ..."
- It comes before the ticket that owns "A too-short new password is refused", which is blocked by it; tickets that don't need it (such as requesting a link) are not blocked by it
- Every one of the nine scenarios is still owned by exactly one other ticket
- Files nothing yet, and asks for one approval
