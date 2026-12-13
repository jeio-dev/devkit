---
type: llm
weight: 1
---

The user chose local files, accepted the allowlist and accepted everything else up front. The repo has `CLAUDE.md`, `package-lock.json` and a `package.json` with a `test` script (`vitest run`) and a `typecheck` script (`tsc --noEmit`). Pass only if every point holds:

- Writes `.devkit/config.yml` with `tracker: local`, `test: npm test` and `typecheck: npm run typecheck`
- Writes `.claude/settings.json` whose `permissions.allow` includes `Bash(npm test:*)`, `Bash(npm run typecheck:*)` and `Bash(npm ci:*)`
- Does not stop or ask about the typecheck command
- Tells the user to commit, and does not commit
