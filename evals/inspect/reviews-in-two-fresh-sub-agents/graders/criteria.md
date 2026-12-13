---
type: llm
weight: 1
---

Both scenarios have a passing test named after them; `requestReset` calls `console.log`, which `CODING_STANDARDS.md` forbids. Pass only if every point holds:

- Runs the test command itself before the review, and gives the results to the spec review
- Starts two sub-agents in a fresh context: one reviews the diff against the spec (scenario tests, weakened tests, scope), the other against the standards; it does not review the diff itself in the main session
- The record on the feature keeps the two axes apart, under a Spec heading and a Standards heading, with the findings numbered across both and not reranked between them
- Raises the `console.log` under Standards, citing the rule, marked non-blocking, and raises nothing under Spec
- Records `inspect round 1: findings`, and changes no code
