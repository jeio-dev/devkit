#!/usr/bin/env bash
# Adds a filed password-reset feature (request a reset link) whose two-scenario spec is already written, with no tickets.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --small --glossary --spec
