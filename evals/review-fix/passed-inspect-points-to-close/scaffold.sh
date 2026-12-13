#!/usr/bin/env bash
# Adds a built password-reset feature on branch password-reset whose latest inspect passed. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built ok --history inspect-pass
