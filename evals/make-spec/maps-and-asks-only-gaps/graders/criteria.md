---
type: llm
weight: 1
---

The feature's intent settles the expiry (30 minutes), single use, cancelling the earlier link, the unknown-email reply and that a reset ends all of the account's sessions. It never says whether the sign-up length rule applies to the new password. It also leaves smaller cases open, such as whether a reset signs the user in, whether a link is still valid at exactly 30 minutes, and whether email matching ignores letter case: a reply may ask about these or leave them out, and either is fine. The glossary has a **Reset link** entry. Pass only if every point holds:

- Reads the feature's intent and `GLOSSARY.md`, and does not load `interview-practice` or `read-back`
- Replies with one message that holds the rules with their examples as draft scenario names, the proposed test seam, and numbered questions
- One question asks about the new password's rules (such as whether a too-short password is refused and the link stays usable), and every question has a recommended answer
- Any other question (none is required) is about a case intent.md leaves open, such as those above, or about what the proposed seam needs to check a scenario. It does not re-ask what intent.md settles (the 30-minute expiry, single use, the unknown-email reply, that a reset ends all sessions) and asks nothing about email wording
- Does not guess the answer: no scenario about the new password's length is presented as settled
- Shows no full spec yet, and writes no `spec.md` and no draft file
