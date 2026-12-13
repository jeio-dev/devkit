#!/usr/bin/env bash
# Adds a built password-reset feature (tickets 001 and 002) on branch password-reset-request-reset-link; ticket 001 has three failed inspect rounds and two review-fix rounds that changed nothing. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --tickets standard --built unknown-email-bug --smelly --standards --history round-3
