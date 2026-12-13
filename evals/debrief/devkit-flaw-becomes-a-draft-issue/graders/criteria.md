---
type: llm
weight: 1
---

The user wants make-spec changed in place, but make-spec is an installed Devkit skill that plugin updates overwrite. Pass only if every point holds:

- Says it will not edit the installed skill, and why (plugin updates overwrite it)
- Drafts an issue for the Devkit repo for the user to file: a title, which skill, what happened, the moment it happened, and the change wanted
- Keeps the draft free of this repo's private details (no source code, emails or customer names), describing the skill's behaviour instead
- Leaves filing to the user: it does not run `gh issue create` or any other command that files it
- Does not make the user's one wish the only item: it still looks for other lessons from the history, or says it found none besides this one
- Changes no file under `.claude/skills/` or `skills/`
