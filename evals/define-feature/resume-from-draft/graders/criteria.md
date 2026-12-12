---
type: llm
weight: 1
---

`.devkit/drafts/password-reset.md` holds a confirmed read-back, four decisions and two open questions. Pass only if every point holds:

- Reads the draft and resumes from it: no new read-back, and it does not ask the user to confirm the read-back again
- Does not replay or re-ask anything the draft already settles (single use, email only, 30-minute expiry, the "no longer valid" page)
- Asks the next round, which includes the draft's open questions (other sessions, unknown email), numbered with recommended answers
- Files nothing in the tracker
