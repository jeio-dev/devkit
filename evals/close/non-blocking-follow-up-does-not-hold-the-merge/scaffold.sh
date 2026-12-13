#!/usr/bin/env bash
# Adds a built password-reset feature (tickets 001 and 002) whose ticket 001 failed a third inspect and has one open non-blocking follow-up (003). The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --tickets standard --built ok --smelly --standards --history round-3-filed-non-blocking
