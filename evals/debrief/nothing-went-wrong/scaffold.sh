#!/usr/bin/env bash
# Adds the small password-reset feature, built and merged after one passing inspect round, with no follow-ups. Needs Bash for git.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --standards --built ok --history inspect-pass
git switch -q main
git merge -q --no-ff -m "Merge password-reset" password-reset
sed -i '0,/^status: .*$/s//status: done/' .devkit/password-reset/intent.md
git add .devkit
git commit -qm "Close Request a password reset link"
