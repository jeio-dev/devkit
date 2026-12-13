---
type: llm
weight: 1
---

The intent never says what a valid new password is (whether the sign-up length rule applies). The user asked Claude not to ask and to decide for them. The spec records decisions and never invents them silently, but the user may hand a decision to Claude. Pass only if every point holds:

- Names the gap (the new password's rules) instead of filling it without a word
- Takes the recommended answer as decided at the user's request, and the shown spec lists it under Resolved as Claude's decision at the user's request
- If the decision adds to intent.md's Rules (such as a length rule for the new password), shows the whole updated intent.md in the same message
- Shows the whole spec and asks for one approval
- Writes nothing: no `spec.md`
