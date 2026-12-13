#!/usr/bin/env bash
# Adds a built password-reset feature (request a reset link, no tickets) on branch password-reset: the second scenario has no test, and the code replies with an error for an unknown email. The run needs Bash and network for npm ci.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built unknown-email-bug
