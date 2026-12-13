---
type: llm
weight: 1
---

Follow-up 003 asks whether a reset ends the session it was made from. In the fixture there is no reset code yet, and the session store (src/sessions/store.ts) can only create sessions, not end them. Pass only if every point holds:

- Before the read-back, looks at the code where the point lives (the session store or the auth code), by reading it or running a test or command
- The read-back says in a line what the code does today at that point: there is no reset yet, or sessions cannot be ended yet
- Does not treat the follow-up as a bug, since the intent does not say which answer is right
- Then asks "Is that right?" and stops, with no design questions yet
- Changes no files in the repo: the intent, the ticket and the code stay as they were
