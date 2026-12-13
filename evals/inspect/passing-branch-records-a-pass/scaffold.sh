#!/usr/bin/env bash
# Adds a built password-reset feature (request a reset link, no tickets) as a git repo: the code and its two named tests are on branch password-reset, which is checked out. The run needs Bash and network for npm ci.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built ok
