#!/usr/bin/env bash
# Adds a filed password-reset feature (request a reset link) with a spec and no tickets, as a git repo on main. The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --small --spec --git
