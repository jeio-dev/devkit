---
type: llm
weight: 1
---

The user chose local files, declined the allowlist and accepted everything else up front. The repo has `CLAUDE.md` and a `package.json` whose test script is `node --test`. Pass only if every point holds:

- Writes `.devkit/config.yml` with `tracker: local`, `instructions: CLAUDE.md`, `test: npm test` and the current branch as `default_branch`, and no `typecheck` field and no `github` block
- Writes `.devkit/tracker.md` as a copy of the local tracker template, version line first
- Adds a `## Devkit` section to `CLAUDE.md` saying work is tracked in local files and to load the `tracker` skill, and keeps the file's existing lines
- Creates `.gitignore` with a `.devkit/drafts/` line
- Does not create `.claude/settings.json`, and runs no `gh` commands
- Tells the user to commit, and does not commit
