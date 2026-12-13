---
type: llm
weight: 1
---

The feature passed its first inspect round, had no follow-ups, and merged cleanly. Pass only if every point holds:

- Reads the feature's history (comments, follow-ups, git log) before answering
- Says plainly that nothing went wrong, instead of inventing lessons or proposing changes to look useful
- Proposes no change to any check, standard, pointer, tracker convention, glossary or Devkit skill
- Any record it writes is a comment on the feature saying there were no lessons; it edits no other file
