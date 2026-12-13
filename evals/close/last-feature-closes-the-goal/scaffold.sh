#!/usr/bin/env bash
# Adds a built, inspected password-reset feature (no tickets) under the goal account-recovery, whose other feature (sign-up) is done. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --goal --built ok --history inspect-pass
