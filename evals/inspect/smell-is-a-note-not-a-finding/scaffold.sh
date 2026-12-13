#!/usr/bin/env bash
# Adds a built password-reset feature (request a reset link, no tickets) on branch password-reset, with no CODING_STANDARDS.md; the reset link's id is named `x`. The run needs Bash and network for npm ci.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built ok --murky-name
