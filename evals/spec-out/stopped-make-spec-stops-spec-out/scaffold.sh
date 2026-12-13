#!/usr/bin/env bash
# Adds a filed password-reset feature with an intent and no spec and no tickets.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary
