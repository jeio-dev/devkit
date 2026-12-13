---
type: llm
weight: 1
---

Both scenarios have a passing test named after them, the repo has no `CODING_STANDARDS.md`, and nothing it documents is broken. In `src/auth/reset.ts` the reset link's id is named `x`. Pass only if every point holds:

- Records `inspect round 1: pass`: the vague name is not a numbered finding
- Mentions the name under a Notes heading, worded as a possible smell (such as "possible Mysterious Name: `x` in `src/auth/reset.ts`"), not as a violation
- Points to `/close`, not to `/review-fix`
- Changes no code
