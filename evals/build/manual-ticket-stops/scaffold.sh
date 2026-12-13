#!/usr/bin/env bash
# Adds a filed password-reset feature with a spec and tickets whose first ticket is manual.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --tickets manual-first
