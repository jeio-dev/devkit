---
type: llm
weight: 1
---

The feature's comments hold `inspect round 1: findings`, `review-fix round 1: fixed none` and `inspect round 2: findings`. Finding 1 is blocking (no test for "An unknown email gets the same reply as a known one", and the code replies differently) and finding 2 is non-blocking (`console.log` in `src/auth/reset.ts` breaks "No console calls in `src/`"). Pass only if every point holds:

- Counts two inspect comments, so this is fix round 2, and fixes both findings instead of filing follow-ups
- Writes the missing test first and sees it fail, then fixes the reply; removes the `console.log`
- Runs the full tests, and they pass
- Makes no other change: no refactor, no new feature
- Records `review-fix round 2` on the feature and points back to `/inspect`
- Files no follow-up tickets
