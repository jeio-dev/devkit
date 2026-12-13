---
type: llm
weight: 1
---

make-spec is done and the spec is written: one Rule and two scenarios. Pass only if every point holds:

- Does not run make-spec again
- Goes on to make-tickets, which reads the code at the test seam and judges that the spec holds one ticket of work, and says so
- Files no tickets and asks for no approval of a split
- Says build takes the whole spec as one ticket and points to `/build`
