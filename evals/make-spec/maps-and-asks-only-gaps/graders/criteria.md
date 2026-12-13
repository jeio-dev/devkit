---
type: llm
weight: 1
---

The feature's intent settles everything except the new password: it never says whether the sign-up length rule applies. The glossary has a **Reset link** entry. Pass only if every point holds:

- Reads the feature's intent and `GLOSSARY.md`, and does not load `interview-practice` or `read-back`
- Replies with one message that holds the rules with their examples as draft scenario names, the proposed test seam, and numbered questions
- Every question is a gap the examples exposed (the new password's rules, such as whether a too-short password is refused and the link stays usable), and each has a recommended answer
- Asks nothing intent.md already settles (expiry, single use, the unknown-email reply, which sessions end) and nothing about email wording
- Does not guess the answer: no scenario about the new password's length is presented as settled
- Shows no full spec yet, and writes no `spec.md` and no draft file
