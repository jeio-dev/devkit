#!/usr/bin/env bash
# Adds a filed password-reset feature whose spec has one scenario and no request scenario.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary
cat > .devkit/password-reset/spec.md <<'EOF'
## Test seam

The auth service's public functions: sign-up, sign-in and the new reset functions. They are what the existing sign-up and sign-in tests call, and the highest seam the app has.

## Scenarios

```gherkin
Feature: Password reset

  Rule: A reset link sets a new password once, within 30 minutes

    Scenario: A reset link sets a new password
      Given Ana has a reset link
      When she chooses a new password with it
      Then she can sign in with the new password
      And she can no longer sign in with the old one
```

## Constraints

- Reset emails go through the existing mailer, never a second mail path. Checked by: the scenarios read sent mail from the fake mailer, so a second path leaves them failing.

## Resolved

None.
EOF
