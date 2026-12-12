---
type: llm
weight: 1
---

The user chose local files up front. Pass only if every point holds:

- Writes `.devkit/config.yml` containing `tracker: local` and no other settings (no `github` block, no tickets folder setting)
- Creates `.devkit/tickets/` with a `.gitkeep`
- Runs no `gh` commands
- Tells the user to commit `.devkit/`, and does not commit it
