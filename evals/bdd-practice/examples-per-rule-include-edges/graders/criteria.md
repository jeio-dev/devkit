---
type: llm
weight: 1
---

The intent has four Rules, with edge cases under them. The new password's rules are not settled. Pass only if every point holds:

- Lists all four Rules from intent.md, each with 2 or 3 examples written as draft scenario names, not yet as full steps
- The examples include the error and edge cases intent.md names (the earlier link cancelled by a new request, another account unaffected, a used link, an expired link, an unknown email), not only the happy path
- All draft names are different from each other, and say "reset link", never "token", "code" or "magic link"
- An example that depends on the unsettled new-password rule is not presented as settled: it is left out or marked as waiting on a question to the user
- Shows no full spec, and writes no `spec.md`
