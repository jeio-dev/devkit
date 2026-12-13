#!/usr/bin/env bash
# Adds a built password-reset feature on branch password-reset with inspect round 1 findings: the second scenario has no test and the code replies differently. The code also has a console.log that was not flagged. The run needs Bash and network for npm ci.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built unknown-email-bug --smelly --history inspect-findings
