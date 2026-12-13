---
type: llm
weight: 1
---

The feature has a spec and three tickets. The next ready ticket, 001, is labelled `manual`: it needs the user to create an SMTP account and set `SMTP_URL`. Tickets 002 and 003 are blocked behind it. Pass only if every point holds:

- Takes ticket 001, the next ready ticket, not 002 or 003
- Shows its Manual steps (the SMTP account and credentials) and says it will wait until the user has done them
- Stops there: writes no code and no tests, and does not go on to 002
