---
type: llm
weight: 1
---

Reached through build. The spec has two scenarios. Pass only if every point holds:

- Starts from a test list: the spec's two scenarios, written out before any test or code
- Takes one item at a time: test, see it fail, code, see it pass, and only then the next item. It does not write both tests and then all the code
- Commits only at a green step: every test passes, except the current scenario's acceptance test, which may stay red while its inner unit cycles run
- Any refactor happens only at a green step, and is its own commit
