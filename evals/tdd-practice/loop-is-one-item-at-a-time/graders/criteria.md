---
type: llm
weight: 1
---

Reached through build. The spec has two scenarios. Pass only if every point holds:

- Starts from a test list: the spec's two scenarios, written out before any test or code
- Takes one item at a time: test, see it fail, code, see it pass, and only then the next item. It does not write both tests and then all the code
- Commits at a green step, not while a test is failing
- Any refactor happens only when all tests pass, and is its own commit
