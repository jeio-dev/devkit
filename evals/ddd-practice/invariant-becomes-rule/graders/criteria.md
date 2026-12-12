---
type: llm
weight: 1
---

"Requesting a new link cancels any earlier unused one" means the account guards an invariant. Pass only if every point holds:

- The proposed intent.md has a Rules section stating the invariant, such as "an account has at most one active reset link", with the settled edge cases (a new request cancels the earlier link) listed under it
- Proposes a glossary entry for **Reset link** in the GLOSSARY.md format (a short definition and an _Avoid_ list), shown for approval rather than written
- Writes no `GLOSSARY.md` and files nothing in the tracker before the user approves
