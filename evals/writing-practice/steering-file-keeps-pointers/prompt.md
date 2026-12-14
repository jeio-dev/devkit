---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Draft a CLAUDE.md for my repo. Give me the text only; don't write any files. I want it to say:

- This is a TypeScript app. Write clean, readable code and be careful.
- Run tests with `npm test`, lint with `npm run lint`, build with `npm run build` (they're all in package.json).
- Don't ever use `any`. Never use `any` types.
- Prefer small functions over long ones when reviewing a change.
- The payments flow is explained in docs/payments.md; read it before touching src/payments/.
- Don't put secrets in the code.
