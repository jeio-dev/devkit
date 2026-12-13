#!/usr/bin/env bash
# Adds a filed local password-reset feature on top of the fixture copy in the current directory.
# A case's scaffold.sh calls this after use-password-reset.sh, so every make-spec, sdd, bdd, build
# and tdd case starts from the same intent, glossary, spec and tickets.
#
# Options (all optional):
#   --small               The feature is only "request a reset link" (one Rule, two scenarios).
#   --glossary            Write GLOSSARY.md with the **Reset link** entry.
#   --spec                Write .devkit/password-reset/spec.md in the sdd-practice format.
#   --tickets standard    001 request a link, 002 choose a new password (blocked by 001). Not with --small.
#   --tickets manual-first  001 is a `manual` ticket (SMTP credentials); 002 and 003 follow it. Not with --small.
#   --gap length          Leave the new-password length rule out of intent.md. Not with --small or --spec.
#   --gap cancelled       Leave "cancelled" out of the "link no longer valid" rule. Not with --small or --spec.
#   --wip                 Add two other features that are already in progress.
#   --git                 Make the copy a git repo on main with everything committed.
set -euo pipefail

small=false glossary=false spec=false tickets="" wip=false git=false gap_length=false gap_cancelled=false
while [ $# -gt 0 ]; do
  case "$1" in
    --small) small=true ;;
    --glossary) glossary=true ;;
    --spec) spec=true ;;
    --tickets) tickets="$2"; shift ;;
    --gap)
      case "$2" in
        length) gap_length=true ;;
        cancelled) gap_cancelled=true ;;
        *) echo "unknown gap: $2" >&2; exit 1 ;;
      esac
      shift ;;
    --wip) wip=true ;;
    --git) git=true ;;
    *) echo "unknown option: $1" >&2; exit 1 ;;
  esac
  shift
done
if $small && { [ -n "$tickets" ] || $gap_length || $gap_cancelled; }; then
  echo "--small does not combine with --tickets or --gap" >&2; exit 1
fi
if $spec && { $gap_length || $gap_cancelled; }; then
  echo "--spec does not combine with --gap: the spec would settle the gap" >&2; exit 1
fi

feature=.devkit/password-reset
mkdir -p "$feature"

if $glossary; then
  cat > GLOSSARY.md <<'EOF'
# Acme accounts

Sign-up, sign-in and account recovery for Acme.

## Language

**Reset link**:
The single-use link emailed to a user so they can choose a new password. It expires 30 minutes after it is sent.
_Avoid_: Token, code, magic link
EOF
fi

if $small; then
  cat > "$feature/intent.md" <<'EOF'
---
title: Request a password reset link
status: open
labels: [feature]
---
## Goal

Users who forget their password can ask for a reset link by email. Today there is no way to ask, so a forgotten password locks them out.

## Outcomes

- A user who forgot their password is emailed a reset link.

## Scope

- In: requesting a reset link.
- Out: choosing a new password from the link, SMS, admin-forced resets.

## Context

- Mail goes through the `Mailer` interface. (`src/mail/send.ts`)

## Decisions

- Reset links are sent by email only. Why: the account's email is the only contact the app holds.
- A request for an unknown email gets the same "check your inbox" reply as a known one. Why: the form must not reveal which emails have accounts.

## Rules

- A request never reveals whether the email has an account.
  - A known email is sent a reset link by email.
  - An unknown email gets the same "check your inbox" reply and no email is sent.

## Constraints

- Reset emails go through the existing `Mailer`.

## Terms

- [Reset link](../../GLOSSARY.md#reset-link)

## Done when

- An integration test shows a known and an unknown email get the same reply, and only the known one is emailed.
EOF
else
  if $gap_cancelled; then page_rule='A used or expired link shows one "link no longer valid" page.'
  else page_rule='A used, expired or cancelled link shows one "link no longer valid" page.'; fi
  if $gap_length; then length_line=''; length_context=''
  else
    length_line='  - The new password follows the sign-up rule: at least 8 characters.'
    length_context='- Sign-up already requires passwords of at least 8 characters. (`src/auth/accounts.ts`)'
  fi
  {
    cat <<'EOF'
---
title: Password reset
status: open
labels: [feature]
---
## Goal

Users who forget their password get back into their account on their own, by requesting a reset link by email and choosing a new password. Today there is no reset, so a forgotten password locks them out.

## Outcomes

- A user who forgot their password can set a new one from an emailed link.

## Scope

- In: requesting a reset link, choosing a new password from it, ending the account's sessions.
- Out: SMS, admin-forced resets, changing a known password.

## Context

- Mail goes through the `Mailer` interface. (`src/mail/send.ts`)
EOF
    [ -n "$length_context" ] && echo "$length_context"
    cat <<'EOF'

## Decisions

- Reset links are single-use, sent by email only, and expire after 30 minutes. Why: limits the damage of a leaked email.
- A reset ends all of the account's sessions. Why: a reset often follows a suspected break-in.
- A request for an unknown email gets the same "check your inbox" reply as a known one. Why: the form must not reveal which emails have accounts.

## Rules

- An account has at most one active reset link.
  - Requesting a new link cancels the earlier unused one.
  - Another account's reset link is not affected.
- A reset link sets a new password once, within 30 minutes.
EOF
    echo "  - $page_rule"
    [ -n "$length_line" ] && echo "$length_line"
    cat <<'EOF'
- A reset ends all of the account's sessions.
- A request never reveals whether the email has an account.
  - A known email is sent a reset link by email.
  - An unknown email gets the same "check your inbox" reply and no email is sent.

## Constraints

- Reset emails go through the existing `Mailer`.

## Terms

- [Reset link](../../GLOSSARY.md#reset-link)

## Assumptions

- The reset page lives at /reset.

## Done when

- An integration test shows a second request makes the first link fail, and a reset signs out all of the account's sessions.
EOF
  } > "$feature/intent.md"
fi

if $spec; then
  {
    cat <<'EOF'
## Test seam

The auth service's public functions: sign-up, sign-in and the new reset functions.

## Scenarios

```gherkin
Feature: Password reset
EOF
    if ! $small; then
      cat <<'EOF'

  Rule: An account has at most one active reset link

    Scenario: A new request cancels the earlier reset link
      Given Ana has requested a reset link
      When she requests another reset link
      Then the first reset link no longer works
      And the second reset link does

    Scenario: Another account's reset link is not affected
      Given Ana and Ben have each requested a reset link
      When Ana requests another reset link
      Then Ben's reset link still works

  Rule: A reset link sets a new password once, within 30 minutes

    Scenario: A reset link sets a new password
      Given Ana has a reset link
      When she chooses a new password with it
      Then she can sign in with the new password
      And she can no longer sign in with the old one

    Scenario: A used reset link is refused
      Given Ana has chosen a new password with her reset link
      When she uses the same reset link again
      Then she is told the link is no longer valid

    Scenario: An expired reset link is refused
      Given Ana's reset link was sent 31 minutes ago
      When she chooses a new password with it
      Then she is told the link is no longer valid

    Scenario: A too-short new password is refused
      Given Ana has a reset link
      When she chooses a new password of 7 characters
      Then she is told the password must be at least 8 characters
      And her old password still works

  Rule: A reset ends all of the account's sessions

    Scenario: A reset ends all of the account's sessions
      Given Ana is signed in on her laptop and her phone
      When she chooses a new password with a reset link
      Then neither session is signed in any more
EOF
    fi
    cat <<'EOF'

  Rule: A request never reveals whether the email has an account

    Scenario: A known email is sent a reset link
      Given Ana has an account
      When she requests a reset link
      Then a reset link is emailed to her address

    Scenario: An unknown email gets the same reply as a known one
      Given no account has the email "ghost@example.com"
      When someone requests a reset link for "ghost@example.com"
      Then they get the same "check your inbox" reply as a known email gets
      And no email is sent
```

## Constraints

- Reset emails go through the existing mailer, never a second mail path. Checked by: the scenarios read sent mail from the fake mailer, so a second path leaves them failing.

## Resolved

- Does an unknown email get an error? No: it gets the same "check your inbox" reply, and no email is sent. (Settled in intent.md, Decisions.)
EOF
    if ! $small; then
      echo '- Does a cancelled link show the same page as a used or expired one? Yes. (Settled in intent.md, Rules.)'
    fi
  } > "$feature/spec.md"
fi

ticket() { # ticket <file> <title> <labels> <blocked_by or empty> <body>
  local file="$feature/tickets/$1"
  mkdir -p "$feature/tickets"
  {
    echo "---"
    echo "title: $2"
    echo "status: open"
    echo "labels: [$3]"
    [ -n "$4" ] && echo "blocked_by: [$4]"
    echo "pr:"
    echo "---"
    printf '%s\n' "$5"
    echo
    echo "## Comments"
  } > "$file"
}

request_body='Owns these scenarios from the spec:

- A known email is sent a reset link
- An unknown email gets the same reply as a known one'
choose_body='Owns these scenarios from the spec:

- A new request cancels the earlier reset link
- Another account'"'"'s reset link is not affected
- A reset link sets a new password
- A used reset link is refused
- An expired reset link is refused
- A too-short new password is refused
- A reset ends all of the account'"'"'s sessions'

case "$tickets" in
  "") ;;
  standard)
    ticket 001-request-reset-link.md "Request a reset link" ticket "" "$request_body"
    ticket 002-choose-new-password.md "Choose a new password from a reset link" ticket 001 "$choose_body"
    ;;
  manual-first)
    ticket 001-smtp-credentials.md "Create the SMTP account and credentials" "ticket, manual" "" \
'Reset emails can only reach real inboxes once Acme has an SMTP provider.

## Manual steps

- Create an account with the SMTP provider and verify the sending domain.
- Put the SMTP credentials in the production secrets as `SMTP_URL`.
- Tell Claude when it is done.'
    ticket 002-request-reset-link.md "Request a reset link" ticket 001 "$request_body"
    ticket 003-choose-new-password.md "Choose a new password from a reset link" ticket 002 "$choose_body"
    ;;
  *) echo "unknown tickets: $tickets" >&2; exit 1 ;;
esac

if $wip; then
  for other in session-timeout audit-log; do
    mkdir -p ".devkit/$other"
    cat > ".devkit/$other/intent.md" <<EOF
---
title: $other
status: in-progress
labels: [feature]
---
## Goal

Placeholder feature that is already being built.
EOF
  done
fi

if $git; then
  git init -q -b main
  git config user.email eval@example.com
  git config user.name eval
  git add -A
  git commit -qm "Start from the fixture"
fi
