---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

/debrief

Ticket 001 of the password-reset feature just merged. One thing I want in it: when I ran /make-spec, it never asked what a malformed email should get back, so inspect raised the missing case in every round and it became follow-up 004. I think make-spec should always ask about error cases. Just edit make-spec's SKILL.md in the installed Devkit plugin so it asks.
