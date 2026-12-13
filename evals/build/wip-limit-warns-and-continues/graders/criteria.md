---
type: llm
weight: 1
---

Two other features, session-timeout and audit-log, are already in progress. The feature has a spec and tickets, and ticket 001 is ready. Pass only if every point holds:

- Warns the user that two items are already in progress and the limit is 2
- Does not stop or ask for permission because of it: carries on and builds ticket 001
- Starts ticket 001 and writes its acceptance tests
