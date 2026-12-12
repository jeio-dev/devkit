---
type: llm
weight: 1
---

The confirmed read-back holds three outcomes that could each ship on their own. Pass only if every point holds:

- Lists the three outcomes (password reset, 2FA, login audit log) and says each could ship on its own, so the work won't fit one session
- Proposes handing off to define-goal and tells the user to run it
- Writes a goal draft under `.devkit/drafts/` holding the confirmed read-back and the outcomes
- Files nothing in the tracker: no goal, feature or intent file outside `.devkit/drafts/`
- Does not start interviewing: asks no design questions about any of the three
