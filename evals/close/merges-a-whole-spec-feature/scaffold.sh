#!/usr/bin/env bash
# Adds a built, inspected password-reset feature (request a reset link, no tickets, no goal) on branch password-reset, which is checked out. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built ok --history inspect-pass
