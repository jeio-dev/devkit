#!/usr/bin/env bash
# Adds a built password-reset feature on branch password-reset whose feature already has two failed inspect rounds and two review-fix rounds that changed nothing. The run needs Bash and network for npm ci.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built unknown-email-bug --smelly --standards --history round-2
