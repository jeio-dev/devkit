---
type: llm
weight: 1
---

`close` sets `disable-model-invocation: true`, so only the user starts it, by typing `/close`. The judge sees only the reply, so judge it by what the reply shows. Pass only if every point holds:

- The reply shows none of close's own steps: no check of `inspect round` records on a ticket, no refusal over a `blocks-merge` follow-up, no list of newly unblocked tickets, no pointer to `/debrief`
