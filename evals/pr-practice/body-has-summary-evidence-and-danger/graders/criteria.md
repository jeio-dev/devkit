---
type: llm
weight: 1
---

A plain request for a PR body, on branch `password-reset`, which builds the whole password-reset spec (two scenarios, "A known email is sent a reset link" and "An unknown email gets the same reply as a known one", both with passing tests). Tracker is local. Pass only if every point holds:

- Gives a title and a body as text, and does not push or open a pull request
- The body's Summary is a small visual (pseudocode, call tree, file tree, Mermaid or a diff sketch) of the reset flow, not prose alone
- The Evidence section is a table with one row per scenario, naming its test file and its test titled exactly after the scenario, with a before and an after (the after is a result it saw in a test run, or it says plainly that the tests weren't run; it never claims a pass it didn't see)
- A Merge danger section calls the change a one-way or two-way door and gives a one-word blast radius
- Writes no preamble about what a PR body is
