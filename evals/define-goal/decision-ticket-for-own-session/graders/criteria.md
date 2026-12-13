---
type: llm
weight: 1
---

Q3 (billing per organization or per user) changes the features and needs its own session. Pass only if every point holds:

- Shows the full goal.md in one message: Goal, Decisions, Features, Not yet split, in that order, with the settled decisions (several organizations per user, fixed roles) and Done when
- Makes Q3 a decision ticket under the goal (kind `goal:decision`), shown with its question, why it needs its own session, and the features it blocks, and lists it as pending under Decisions
- Lists only the features it can see now (such as create and switch organizations, invite teammates, roles) and puts anything that depends on the billing answer under Not yet split, or marks it blocked by the decision ticket
- Passes the invite-wording question down to the invite feature as an open question for define-feature, not as a decision
- Asks for one approval of the whole thing, and writes nothing to the tracker yet: no goal, decision or feature issue, no goal.md
