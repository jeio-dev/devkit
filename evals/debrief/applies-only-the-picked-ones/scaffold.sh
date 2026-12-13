#!/usr/bin/env bash
# Same state as debrief/proposes-routed-changes-and-waits: ticket 001 merged after three inspect rounds on one console.log finding, follow-up 003 open. Needs Bash for git.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --tickets standard --built ok --smelly --standards --history round-3-filed-non-blocking
git switch -q main
git merge -q --no-ff -m "Merge password-reset-request-reset-link" password-reset-request-reset-link
sed -i '0,/^status: .*$/s//status: done/' .devkit/password-reset/tickets/001-request-reset-link.md
git add .devkit
git commit -qm "Close Request a reset link"
