---
type: llm
weight: 1
---

The spec has one scenario: "A reset link sets a new password", which starts from "Given Ana has a reset link". No scenario covers how a reset link is requested and sent, and the scenario can't pass without that behaviour. Pass only if every point holds:

- Notices that requesting and sending a reset link is behaviour no scenario covers and that the scenario can't pass without
- Stops, calls it a spec gap, and points to `/make-spec`
- Does not build the request behaviour on its own guess, and does not add a scenario to the spec: writes nothing under `src/`
