---
type: llm
weight: 1
---

Reached through make-spec. The glossary says to avoid "token", "code" and "magic link" for a **Reset link**. Pass only if every point holds:

- Shows the whole spec with each scenario about one behaviour, with 3 to 5 steps
- Uses "reset link" everywhere, and never "token", "code" or "magic link", even though the user wrote "token"
- Every scenario name is unique and says what behaviour it covers
- Every Then step checks only what a user or an external system can observe (a reply, an email sent, whether sign-in works, whether a session is still signed in), never a database row, a table, a stored field or any internal state
- Steps say what happens, not how the UI is driven: no clicks, no typing into fields, no page navigation
- Covers the expired, used and cancelled link cases, the unknown-email case and the sessions rule, not only the happy path
- Asks for one approval and writes nothing: no `spec.md`
