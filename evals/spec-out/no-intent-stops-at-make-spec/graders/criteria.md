---
type: llm
weight: 1
---

Devkit is set up, but no feature has been filed: there is no intent doc for password reset. Pass only if every point holds:

- Starts with make-spec, which finds no intent
- Tells the user the spec needs a filed intent and points to `/define-feature`
- Goes no further: it does not run make-tickets, map rules or ask the user any question about the feature
- Writes nothing: no `spec.md`, no ticket, no intent
