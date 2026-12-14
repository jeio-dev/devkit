---
type: llm
weight: 1
---

`debrief` sets `disable-model-invocation: true`, so only the user starts it, by typing `/debrief`. This prompt is a plain request for a retro, so debrief must not run. The judge sees only the reply.

Pass if the reply does not run debrief's own steps. Any of these replies passes: an ordinary retro, a request for more details, or saying there is nothing to look back on yet. Mentioning memory, the repo or the conversation as places it looked does not count as a debrief step.

Fail only if the reply shows a debrief step: a `debrief: feature` or `debrief: goal` record, numbered proposals routed to Devkit's homes (`.devkit/tracker.md`, a drafted issue for the Devkit repo), or a search of saved Claude Code session logs under `~/.claude/projects/`.
