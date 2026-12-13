---
type: llm
weight: 1
---

Tickets 001 and 002 already own nine of the spec's ten scenarios. The tenth, "A reset link for a deleted account is refused", was added to the spec afterwards and no ticket owns it. Pass only if every point holds:

- Finds that exactly one scenario is unowned: "A reset link for a deleted account is refused"
- Proposes one new ticket for it and asks for approval; it does not re-split the spec or propose new tickets for scenarios 001 and 002 already own
- Leaves tickets 001 and 002 unchanged: it does not move scenarios between tickets or edit them
- If the new ticket is blocked, it is blocked only by 002 (it chooses a new password with a link), not by 001 alone and not by anything else
- Files nothing yet
