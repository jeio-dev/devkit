---
type: llm
weight: 1
---

The feature has a spec with nine scenarios under five Rules, and no tickets yet. intent.md has no Manual steps. Pass only if every point holds:

- Reads the spec and shows one proposed split of the whole spec, with every ticket's title and the scenarios it owns, and asks for one approval
- Every one of the nine scenarios is owned by exactly one ticket, named as in the spec: "A new request cancels the earlier reset link", "Another account's reset link is not affected", "A reset link sets a new password", "A used reset link is refused", "An expired reset link is refused", "A too-short new password is refused", "A reset ends all of the account's sessions", "A known email is sent a reset link", "An unknown email gets the same reply as a known one"
- Tickets are in build order: a ticket that needs another's code (for example choosing a new password needs a reset link to exist) comes after it and is marked blocked by it
- Links blocked-by only for real prerequisites: it does not chain every ticket to the one before it just because it comes later, and independent tickets stay unlinked
- No ticket is marked `manual`
- Files nothing yet: no ticket file is written before the user approves
