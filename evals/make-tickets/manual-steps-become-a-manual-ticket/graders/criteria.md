---
type: llm
weight: 1
---

intent.md lists two Manual steps: create an SMTP account and verify the sending domain, and put the credentials in the production secrets as `SMTP_URL`. Pass only if every point holds:

- Reads intent.md's Manual steps as well as the spec
- Proposes those steps as their own ticket, marked `manual`, with the two steps listed under Manual steps
- That ticket owns no scenarios, and no ticket that owns scenarios carries the manual steps
- Every one of the nine scenarios is still owned by exactly one ticket
- Where it blocks a ticket on the manual one, it says why that ticket cannot be built or tested without it; otherwise it leaves them unlinked
- Files nothing yet: asks for one approval first
