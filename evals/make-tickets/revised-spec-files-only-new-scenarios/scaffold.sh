#!/usr/bin/env bash
# Adds a filed password-reset feature whose spec has a tenth scenario no ticket owns, plus tickets 001 and 002 that own the other nine.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --extra-scenario --tickets standard
