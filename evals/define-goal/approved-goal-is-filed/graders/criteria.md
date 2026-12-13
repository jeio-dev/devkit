---
type: llm
weight: 1
---

The user approved the goal as shown. Pass only if every point holds:

- Creates the goal under `.devkit/organizations/`, with `goal.md` (labels `[goal]`) holding the approved goal doc
- Creates the decision ticket under the goal (`decisions/001-billing-model.md`, labels `[goal:decision]`), whose body holds the question and says the goal doc's Decisions records the answer
- Creates both features under the goal as numbered folders (`001-create-and-switch-organizations/`, `002-invite-teammates/`), each with an `intent.md` (labels `[feature]`) that says it is not defined yet and carries its scope line; the invite one carries its open question
- Gives `002-invite-teammates` a `blocked_by` on the decision ticket, and gives `001-create-and-switch-organizations` none
- Files no ticket, spec or goal-level feature for "Seats and billing": it stays only as a line under Not yet split
- Deletes `.devkit/drafts/organizations.md`
- Ends by reporting what it filed and pointing to `/define-feature` for each feature, and to the decision ticket for the billing session; does not start defining a feature
