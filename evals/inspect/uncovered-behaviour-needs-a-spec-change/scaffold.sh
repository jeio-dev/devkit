#!/usr/bin/env bash
# Adds a built password-reset feature on branch password-reset whose code also refuses an email without "@", which no scenario covers. The run needs Bash and network for npm ci.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built uncovered
