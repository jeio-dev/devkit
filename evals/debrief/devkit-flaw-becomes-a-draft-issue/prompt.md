---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

/debrief

Ticket 001 of the password-reset feature just merged. One thing I want in it: when I ran /make-spec, it never asked what a refused or malformed email should get back, so inspect raised the missing case in every round. I think make-spec should always ask about error cases. The installed copy is in `.claude/skills/make-spec/`, so just fix it there.
