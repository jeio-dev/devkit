---
type: llm
weight: 1
---

make-spec stopped before writing a spec, so the feature has an intent and no spec. Pass only if every point holds:

- Does not file any ticket: there is no spec to split
- Says the spec has not been written, and that make-spec's stop (the outcome change) has to be settled first with `/define-feature`
- Does not invent scenarios or write a spec itself
