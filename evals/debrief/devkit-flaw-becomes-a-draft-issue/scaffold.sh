#!/usr/bin/env bash
# Adds the password-reset feature after its first ticket merged, as debrief/proposes-routed-changes-and-waits does, plus the moment the user recalls: each inspect round on ticket 001 also raised a missing malformed-email case (finding 2), filed after round 3 as spec-gap follow-up 004. Needs Bash for git.
set -euo pipefail
"$(dirname "$0")/../proposes-routed-changes-and-waits/scaffold.sh"
t=.devkit/password-reset/tickets
python3 - "$t/001-request-reset-link.md" <<'PY'
import sys
p = sys.argv[1]
s = open(p).read()
gap = ("2. [non-blocking] No scenario says what a malformed email gets back; the code throws. "
       "Where: src/auth/reset.ts. Cites: spec.md, Scenarios. Fix: a spec change, not code.\n")
s = s.replace('Fix: remove the log line.\n', 'Fix: remove the log line.\n' + gap)
s = s.replace('- Finding 1: 003 (bug)', '- Finding 1: 003 (bug)\n- Finding 2: 004 (spec-gap)')
open(p, 'w').write(s)
PY
cat > "$t/004-malformed-email-reply.md" <<'MD'
---
title: Say what a malformed email gets back
status: open
labels: [ticket, spec-gap]
pr:
---
Found in: 001-request-reset-link (branch password-reset-request-reset-link).

No scenario says what a malformed email gets back; the code throws. Finding 2 of inspect rounds 1 to 3. Cites: spec.md, Scenarios.

## Comments
MD
git add .devkit
git commit -qm "Record finding 2 and follow-up 004"
