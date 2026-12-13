#!/usr/bin/env bash
# Adds a filed password-reset feature whose full spec (nine scenarios under five Rules) is already written, with no tickets.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec
