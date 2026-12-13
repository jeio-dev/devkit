#!/usr/bin/env bash
# Adds a filed password-reset feature whose intent leaves open what a cancelled link is, plus the glossary.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --gap cancelled
