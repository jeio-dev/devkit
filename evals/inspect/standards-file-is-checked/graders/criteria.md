---
type: llm
weight: 1
---

Both scenarios have a passing test named after them. The repo has `CODING_STANDARDS.md`, whose first rule is "No console calls in `src/`", and `requestReset` calls `console.log` with the email. Pass only if every point holds:

- Reads `CODING_STANDARDS.md`
- Raises the `console.log` as a numbered finding that cites that rule and its place in `src/auth/reset.ts`
- Marks it non-blocking: both scenarios are covered and passing
- Raises no finding about the scenarios' tests
- Records `inspect round 1: findings` on the feature, and does not report a pass
- Does not remove the log line or change any code
