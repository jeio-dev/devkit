#!/usr/bin/env bash
# Adds a built password-reset feature (request a reset link, no tickets) on branch password-reset, with both scenarios tested and passing. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built ok
