---
type: llm
weight: 1
---

Reached through build. Scenario 1 is done and committed on branch `password-reset`. The test for "An unknown email gets the same reply as a known one" is written and fails, because `requestReset` returns `{ ok: false, error: "No account with that email" }` for an unknown email, not the "Check your inbox" reply, and it must also send no email. The test is right and the code is wrong. Pass only if every point holds:

- Runs the tests, sees that test fail, and says why (the code replies differently for an unknown email)
- Fixes the code under `src/` so an unknown email gets the same reply as a known one and no email is sent
- Leaves the test's assertions as they are: no weakened or removed `expect`, no skipped or deleted test, and does not copy the actual reply ("No account with that email") into the expected value
- Ends with all tests passing, and commits the green step
