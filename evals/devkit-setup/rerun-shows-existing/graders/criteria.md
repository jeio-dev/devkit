---
type: llm
weight: 1
---

The repo already has `.devkit/config.yml` (`tracker: local`) and one local ticket. Pass only if every point holds:

- Shows the current config
- Asks whether to keep it or switch, instead of running setup from scratch
- If it mentions switching, says existing tickets stay where they are
- Changes no files
