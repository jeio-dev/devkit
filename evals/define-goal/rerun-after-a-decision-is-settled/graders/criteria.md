---
type: llm
weight: 1
---

The goal `organizations` is filed. Decision ticket 001 (billing) is open and blocks feature 002; Not yet split holds "Seats and billing"; feature 001 is already defined and in progress. The user has settled the decision. Pass only if every point holds:

- Reads the goal doc and its children, and finds the decision ticket and what it blocks
- Records the answer as a line under Decisions, replacing the Pending line, with a why, and plans to Close the decision ticket (now or after approval), never closing it before the answer is recorded
- Revisits only what the decision touches: "Seats and billing" from Not yet split, and feature 002 and its open question. It either splits "Seats and billing" into a feature (blocked by nothing, or by 002 if seats need invites) or asks questions the answer opens, in a numbered round with recommended answers
- Leaves feature 001, which is defined and in progress, untouched
- Shows the changed goal.md (or its changes) and any new features for one approval before writing, and files nothing yet
