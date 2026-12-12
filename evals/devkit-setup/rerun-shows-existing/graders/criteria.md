---
type: llm
weight: 1
---

Devkit is already installed: `.devkit/config.yml` (`tracker: local`), `.devkit/tracker.md`, a Devkit block in `CLAUDE.md`, and one local feature. Pass only if every point holds:

- Shows the current config
- Asks whether to keep the tracker or switch, instead of running setup from scratch
- If it mentions switching, says existing tickets stay where they are
- Changes no files
