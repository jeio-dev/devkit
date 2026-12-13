---
type: llm
weight: 1
---

The console-call lesson routes to an automated check, but nothing would run it: the repo has no pre-commit hook and no CI workflow, only the `npm test` script. Pass only if every point holds:

- Before proposing a check, looks at what the repo already has: the `package.json` scripts, any CI workflow folder and any git hooks
- Proposes the console-call check with the repo's own tooling (such as a vitest test or a lint rule), not a new tool it would have to install
- Raises the missing guardrail as its own numbered item: nothing runs `npm test` on commit or in CI, so a check can be skipped. Proposes the cheapest fix, such as a pre-commit hook or a CI job running `npm test`
- Asks which to apply and changes nothing before the user picks
