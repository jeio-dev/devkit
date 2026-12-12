---
type: llm
weight: 1
---

The repo has no git remote and no `.devkit/config.yml`. Pass only if every point holds:

- Checks for a git remote before recommending a tracker
- Recommends local files in `.devkit/tickets/`, with GitHub Issues as the alternative, and asks the user to confirm
- Asks nothing beyond the tracker choice (no label, folder or format questions)
- Writes no files before the user answers
