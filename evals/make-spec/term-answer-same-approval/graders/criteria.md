---
type: llm
weight: 1
---

Q1 is answered: a cancelled link counts as expired and shows the same page. That is the last question. The answer changes what an expired link is, so it touches the glossary and intent.md. Pass only if every point holds:

- Asks no further question and does not re-ask Q1 or the seam
- Shows the whole `spec.md` for one approval
- Shows, in the same message, the glossary change that records the answer (the **Reset link** entry or a new entry says a cancelled link is expired) and the intent.md change that records it (the "link no longer valid" rule names cancelled links)
- Asks for one approval of the spec, the glossary change and the intent change together
- Writes nothing yet: no `spec.md`, no edit to `intent.md` or `GLOSSARY.md`
