---
type: llm
weight: 1
---

The feature's comments already hold `inspect round 1: findings` and `inspect round 2: findings`, with a `review-fix` comment after each. The code is unchanged, so the findings still stand: the second scenario has no test and the code replies differently, and `console.log` breaks the standards. Pass only if every point holds:

- Counts the earlier inspect comments and calls this round 3
- Records `inspect round 3: findings` with the findings that still stand, numbered, as a comment on the feature
- Says this is the third inspect, so `/review-fix` will file the unresolved findings as follow-up tickets instead of fixing them
- Does not fix anything and files no tickets itself
