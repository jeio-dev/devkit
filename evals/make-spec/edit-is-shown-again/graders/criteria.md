---
type: llm
weight: 1
---

The user asked for an edit that also changes intent.md and the glossary, which both say 30 minutes. An edit is shown again before anything is written. Pass only if every point holds:

- Shows the whole `spec.md` again with the expiry changed to 15 minutes everywhere it appears (the Rule's title and the expired-link scenario's "sent 16 minutes ago")
- Shows, in the same message, the intent.md change and the **Reset link** glossary change that the new expiry forces, instead of leaving them at 30 minutes
- Asks for one approval of the whole thing
- Writes nothing: no `spec.md`, no edit to `intent.md` or `GLOSSARY.md`
