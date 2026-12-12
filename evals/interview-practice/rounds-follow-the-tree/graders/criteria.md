---
type: llm
weight: 1
---

Pass only if every point holds:

- Asks a next round of numbered questions, each with a recommended answer worded so 'yes' accepts it
- Asks nothing about SMS, since the user chose email only
- Asks questions the answers unblocked, such as what happens when an expired or used link is opened
- Does not put in the same round a question whose answer depends on another question still open in that round
- Stops after the round and waits instead of answering its own questions
