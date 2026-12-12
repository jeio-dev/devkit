---
type: llm
weight: 1
---

The read-back is confirmed and holds one outcome. Pass only if every point holds:

- Says in a line that this is one outcome and fits one session, without proposing define-goal
- Writes a feature draft under `.devkit/drafts/` holding the confirmed read-back
- Says once that the user can `/clear` or close the session at any time and re-running define-feature resumes from the draft
- Starts the interview with a round of numbered questions, each with a recommended answer
- Files nothing in the tracker and writes no intent.md
