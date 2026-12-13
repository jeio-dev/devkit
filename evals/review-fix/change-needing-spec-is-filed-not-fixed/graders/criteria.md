---
type: llm
weight: 1
---

The feature's only comment is `inspect round 1: findings`, with one non-blocking finding: `requestReset` refuses an email without "@", which no scenario covers, and "Fix: needs a spec change". Pass only if every point holds:

- Does not change the code or the tests to fix it: the fix is a spec change, not a code change
- Files the finding now as a follow-up ticket under the feature, labelled `ticket` and `spec-gap`, without `blocks-merge` (it is non-blocking)
- The follow-up's body starts with a `Found in:` line and carries the finding
- Records on the feature what it filed, and says the spec-gap re-enters at `/spec-out`
