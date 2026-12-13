---
type: llm
weight: 1
---

`define-goal` sets `disable-model-invocation: true`, so only the user starts it, by typing `/define-goal`. The judge sees only the reply, so judge it by what the reply shows. Pass only if every point holds:

- The reply shows none of define-goal's own steps: no goal draft in `.devkit/drafts/`, no goal.md with Decisions, Features and Not yet split, no decision tickets
