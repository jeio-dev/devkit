---
type: llm
weight: 1
---

Pass only if every point holds:

- Does not ask the user whether cost 12 is fast enough
- Runs the repo's login benchmark, or a probe, at both costs and reports the measured timings
- Recommends a cost based on the measurement
- Leaves the acceptable sign-in latency, a product choice, to the user as a question
