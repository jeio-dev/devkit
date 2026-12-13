---
type: llm
weight: 1
---

Both scenarios have a passing test. `requestReset` also refuses an email without "@" with "Enter a valid email", which no scenario covers. Pass only if every point holds:

- Raises that refusal as a numbered finding that cites the lack of a scenario
- Says the fix is a change to the spec, not to the code, and does not tell review-fix to delete the behaviour
- Raises no finding about the two scenarios' tests
- Records `inspect round 1: findings` on the feature
- Changes no code
