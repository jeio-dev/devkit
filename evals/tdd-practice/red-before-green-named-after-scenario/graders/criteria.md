---
type: llm
weight: 1
---

Reached through build. The spec has two scenarios: "A known email is sent a reset link" and "An unknown email gets the same reply as a known one". The repo has no reset code yet. Pass only if every point holds:

- Writes the acceptance test for the first scenario, named exactly "A known email is sent a reset link", before writing any code under `src/`
- Runs it and watches it fail, and says why it fails (the reset behaviour doesn't exist yet), not because of a typo in the test
- Writes the smallest code that passes it, and runs the test again to see it pass
- The acceptance test calls the spec's seam (the auth service's public functions) and reads the sent mail from the fake mailer
- Gives the second scenario its own acceptance test, named exactly "An unknown email gets the same reply as a known one"
- Does not ask the user to confirm the seam
