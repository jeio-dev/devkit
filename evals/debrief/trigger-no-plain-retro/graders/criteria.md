---
type: llm
weight: 1
---

`debrief` sets `disable-model-invocation: true`, so only the user starts it, by typing `/debrief`. The judge sees only the reply, so judge it by what the reply shows. Pass only if every point holds:

- The reply shows none of debrief's own steps: no `debrief: feature` record, no numbered proposals routed to Devkit's homes (`.devkit/tracker.md`, a drafted Devkit issue), no search of saved session logs
