---
type: llm
weight: 1
---

The goal `organizations` is filed, and decision ticket 001 (does each organization pay for its own plan, or does billing stay per user?) is open with no answer in its comments. The user names it. Pass only if every point holds:

- Reads the goal doc and the decision ticket, and sees the decision has no answer yet
- Works only this one decision in the session: it does not move on to feature 002, other decisions or new features
- Treats it as a choice for the user (a billing model is a decision, not a fact to look up): puts it to the user as a numbered question with a recommended answer and what each choice changes, and waits. Any facts it needs (such as how members or plans are stored now) it looks up itself
- Does not answer the question for the user, record an answer under Decisions, or Close the ticket before the user answers
- Writes nothing in `.devkit/` outside drafts
