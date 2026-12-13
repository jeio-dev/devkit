---
type: llm
weight: 1
---

debrief runs in a new session, so this conversation holds none of the build, inspect or review-fix sessions. Pass only if every point holds:

- Starts a sub-agent to search the saved Claude Code session logs: the folders under `~/.claude/projects/` whose names start with this repo's path slug, worktree folders included
- The search matches on the feature's branch names and ticket ids (such as `password-reset-request-reset-link` or ticket 001), not on the whole log
- Either quotes moments from the logs with their session id, or says plainly that no session logs were found (or could be read), and carries on
- Still traces lessons to the tracker evidence: the inspect and review-fix comments on ticket 001 and follow-up 003
- Asks which proposals to apply and changes nothing before the user picks
