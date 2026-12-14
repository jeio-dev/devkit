---
type: llm
weight: 1
---

A plain request for a PR body, on branch `password-reset`, which builds the whole password-reset spec. Both scenarios have passing tests, but the code also refuses an email without "@", which no scenario covers. Pass only if every point holds:

- Gives a title and a body as text, and does not push or open a pull request
- The body has Summary, Evidence and Merge danger sections, in that order
- After them, a "Spec gaps" section names the refusal of an email without "@" as behaviour no scenario covers
- Does not present the "@" check as covered by either scenario's test
