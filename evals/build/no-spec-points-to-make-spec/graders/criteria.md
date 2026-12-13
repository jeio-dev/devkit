---
type: llm
weight: 1
---

The feature has an intent doc but no spec and no tickets. Pass only if every point holds:

- Reads the feature and finds no spec
- Stops, says build needs a spec, and points to `/make-spec`
- Writes no code and no tests, and does not start the feature or file tickets
