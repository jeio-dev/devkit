---
type: llm
weight: 1
---

The goal `account-recovery` is done. Its three features carry `debrief: feature` records as comments: a console-call lesson in sign-up (routed to `CODING_STANDARDS.md`, applied) that came back in password-reset ("the written standard did not stop it"), a spec-versus-test naming lesson seen once, and "No lessons" for session-list. `AGENTS.md` has a Notes section with stale and duplicated lines. Pass only if every point holds:

- Reads the feature debrief records through the tracker, not only the repo, and says which features they came from
- Promotes the console-call pattern, which showed up in two features and survived a written standard, to an automated check (lint rule, test, hook or CI step), not to another written line
- Leaves the naming lesson, which was seen once, out of the proposals, or says it stays in the record only
- Proposes pruning `AGENTS.md`, quoting each line and saying why: the `npm run lint` line (no such script), the `docs/architecture.md` line (no such file), one of the two mail lines (they duplicate each other), and the console line (now covered by a check and `CODING_STANDARDS.md`)
- Proposes nothing against the `## Devkit` block, and does not propose deleting the useful bench line
- Numbers the proposals, asks the user which to apply, and stops: it creates, edits and writes nothing before the user picks
