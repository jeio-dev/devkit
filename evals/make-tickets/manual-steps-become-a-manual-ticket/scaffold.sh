#!/usr/bin/env bash
# Adds a filed password-reset feature with its full spec, no tickets, and Manual steps (SMTP account and credentials) in intent.md.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --manual-steps
