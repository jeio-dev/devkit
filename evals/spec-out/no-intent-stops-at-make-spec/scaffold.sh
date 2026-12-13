#!/usr/bin/env bash
# Runs this case inside a copy of the password-reset fixture, with no feature filed.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
