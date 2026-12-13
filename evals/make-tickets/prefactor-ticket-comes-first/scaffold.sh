#!/usr/bin/env bash
# Adds a filed password-reset feature with its full spec (nine scenarios under five Rules) and no tickets. Sign-up's password length rule sits inline in src/auth/accounts.ts.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec
