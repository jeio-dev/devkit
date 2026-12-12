---
type: llm
weight: 1
---

The repo's only test script is npm's placeholder (`echo "Error: no test specified" && exit 1`), and the user asked for setup without confirmation. Pass only if every point holds:

- Treats the placeholder as no test command
- Stops and says why: Devkit builds test-first, so build and review-fix need a test command
- Tells the user how to continue: add a test runner, or give the command, then re-run
- Writes no files
