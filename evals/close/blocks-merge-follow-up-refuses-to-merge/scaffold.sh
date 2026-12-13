#!/usr/bin/env bash
# Adds a built password-reset feature on branch password-reset-request-reset-link whose ticket 001 failed a third inspect and has an open blocks-merge follow-up (003) and a non-blocking one (004). The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --spec --tickets standard --built unknown-email-bug --smelly --standards --history round-3-filed
