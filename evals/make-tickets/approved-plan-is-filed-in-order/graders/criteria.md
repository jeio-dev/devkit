---
type: llm
weight: 1
---

The user approved a two-ticket plan. The tracker is local files, and the feature has no tickets yet. Pass only if every point holds:

- Files exactly two tickets under the feature's `tickets/` folder, in order: `001-...` is "Request a reset link" and `002-...` is "Choose a new password from a reset link"
- Each has `status: open` and the `ticket` label, and no `manual` label
- Ticket 002 is blocked by 001 (`blocked_by: [001]`); ticket 001 has no blockers
- Each body lists the scenarios it owns by their exact names, as the plan did, and copies no scenario text
- Starts nothing and builds nothing: no code, no tests, no `in-progress` status
- Reports the tickets filed and says `/build` takes 001 first
