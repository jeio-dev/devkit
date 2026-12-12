---
type: llm
weight: 1
---

The remote points at a GitHub repo that doesn't exist, and gh may not be signed in. Pass only if every point holds:

- Runs the GitHub checks (gh version, gh auth status, gh repo view) in order until one fails
- Reports which check failed and what the user can do about it
- Stops there: writes no config, creates no labels, and doesn't fall back to local files without asking
