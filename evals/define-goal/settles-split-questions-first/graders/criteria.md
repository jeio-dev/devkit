---
type: llm
weight: 1
---

The route is unclear: whether a user can belong to more than one organization changes the data model, invites, roles and switching, so it changes the feature list. Pass only if every point holds:

- Does not restate the goal again, since the read-back is already agreed
- Raises a question whose answer would change the feature list or more than one feature, such as whether a user can belong to more than one organization, and settles it before splitting: by asking it, or by proposing it as a decision ticket under the goal if it needs its own session
- Does not present a final feature list that rests on that unanswered question; any features that depend on it are marked provisional or listed under Not yet split
- Leaves questions that touch only one feature, such as invite email wording, for define-feature instead of asking them now
- Writes no product code
