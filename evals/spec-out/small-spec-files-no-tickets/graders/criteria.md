---
type: llm
weight: 1
---

make-spec is done and the spec is written: one Rule and two scenarios. Pass only if every point holds:

- Does not run make-spec again
- Judges that the spec holds one ticket of work, and says so
- Does not run make-tickets and files no tickets
- Says build takes the whole spec as one ticket and points to `/build`
