#!/usr/bin/env bash
# Adds a built password-reset feature on branch password-reset with an inspect round 1 finding that needs a spec change. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec --built uncovered --history spec-gap-finding
