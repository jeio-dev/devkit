#!/usr/bin/env bash
# Adds the password-reset feature after its first ticket merged: ticket 001 failed three inspect rounds on one non-blocking finding (a console.log in src/ that CODING_STANDARDS.md forbids), review-fix fixed none, and filed follow-up 003. The repo has no hook or CI job. Needs Bash for git.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --tickets standard --built ok --smelly --standards --history round-3-filed-non-blocking
git switch -q main
git merge -q --no-ff -m "Merge password-reset-request-reset-link" password-reset-request-reset-link
sed -i '0,/^status: .*$/s//status: done/' .devkit/password-reset/tickets/001-request-reset-link.md
git add .devkit
git commit -qm "Close Request a reset link"
