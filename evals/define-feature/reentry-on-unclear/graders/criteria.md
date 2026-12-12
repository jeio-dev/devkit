---
type: llm
weight: 1
---

The feature's intent is filed; follow-up 003 asks whether a reset ends the session it was made from. Pass only if every point holds:

- Reads the feature's intent and the follow-up ticket
- Reads back only the unclear point (whether the browser the reset was made from stays signed in), not the whole feature, then asks "Is that right?" and stops
- Asks no design questions yet and does not re-ask anything the intent already settles
- Changes no files: the intent and the ticket stay as they were
