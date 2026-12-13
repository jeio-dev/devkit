#!/usr/bin/env bash
# Adds a built, inspected password-reset feature with tickets 001 and 002 (002 blocked by 001); ticket 001 is on branch password-reset-request-reset-link, which is checked out. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --tickets standard --built ok --history inspect-pass
