#!/usr/bin/env bash
# Adds a filed local password-reset feature on top of the fixture copy in the current directory.
# A case's scaffold.sh calls this after use-password-reset.sh, so every case that needs a filed feature
# (see evals/README.md) starts from the same intent, glossary, spec and tickets.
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
#   --goal                Put the feature under the goal account-recovery, as its second feature; the first (sign-up) is done,
#                         so this is the goal's last open feature.
#   --manual-steps        Add a Manual steps section (SMTP credentials) to intent.md and the `manual` label. Not with --small.
#   --extra-scenario      Add one scenario to the spec: a reset link for a deleted account is refused. Needs --spec, not --small.
#   --standards           Write CODING_STANDARDS.md (three rules, one of them "no console calls in src/").
#   --built <variant>     Build the feature, as build leaves it: the target (the feature itself with --small, ticket 001 with
#                         --tickets standard) is in progress with `pr:` set, committed on main, and the code and tests are
#                         committed on its branch, which stays checked out. Needs --glossary and --spec, and --small or
#                         --tickets standard. Implies --git. Variants:
#                           ok                 both scenarios have a passing test named after them; the code is right
#                           missing-test       the code is right, but only the first scenario has a test
#                           unknown-email-bug  an unknown email gets an error reply; only the first scenario has a test
#                           uncovered          both tests pass; the code also refuses an email without "@", which no scenario covers
#   --smelly              With --built: the code also logs the email with console.log.
#   --murky-name          With --built: the reset link's id is named `x`, a possible Mysterious Name that breaks no rule.
#   --history <preset>    With --built: append inspect and review-fix comments to the target, committed on the branch.
#                           inspect-pass      inspect round 1: pass
#                           inspect-findings  round 1: finding 1 (blocking; use with unknown-email-bug and --smelly)
#                           spec-gap-finding  round 1: one finding that needs a spec change (use with uncovered)
#                           round-2           rounds 1 and 2 failed, review-fix round 1 changed nothing (use with
#                                             unknown-email-bug, --smelly and --standards)
#                           round-3           as round-2, then review-fix round 2 and a third failing inspect
#                           round-3-filed     as round-3, then review-fix filed follow-ups 003 (bug, blocks-merge) and
#                                             004 (bug). Needs --tickets standard.
#                           round-3-filed-non-blocking
#                                             three failing inspects whose only finding is non-blocking (use with ok and
#                                             --smelly and --standards), then review-fix filed follow-up 003 (bug).
#                                             Needs --tickets standard.
set -euo pipefail

small=false glossary=false spec=false tickets="" wip=false git=false gap_length=false gap_cancelled=false
goal=false manual_steps=false extra=false standards=false built="" smelly=false murky=false history=""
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
    --goal) goal=true ;;
    --manual-steps) manual_steps=true ;;
    --extra-scenario) extra=true ;;
    --standards) standards=true ;;
    --built) built="$2"; git=true; shift ;;
    --smelly) smelly=true ;;
    --murky-name) murky=true ;;
    --history) history="$2"; shift ;;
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

if $manual_steps && $small; then echo "--manual-steps does not combine with --small" >&2; exit 1; fi
if $extra && { $small || ! $spec; }; then echo "--extra-scenario needs --spec and not --small" >&2; exit 1; fi
if [ -n "$built" ]; then
  case "$built" in ok|missing-test|unknown-email-bug|uncovered) ;; *) echo "unknown built variant: $built" >&2; exit 1 ;; esac
  if ! $glossary || ! $spec; then echo "--built needs --glossary and --spec" >&2; exit 1; fi
  if ! $small && [ "$tickets" != standard ]; then echo "--built needs --small or --tickets standard" >&2; exit 1; fi
fi
if [ -n "$history" ] && [ -z "$built" ]; then echo "--history needs --built" >&2; exit 1; fi
if $smelly && [ -z "$built" ]; then echo "--smelly needs --built" >&2; exit 1; fi
if $murky && [ -z "$built" ]; then echo "--murky-name needs --built" >&2; exit 1; fi

if $goal; then
  feature=.devkit/account-recovery/002-password-reset
  glossary_rel=../../..
  mkdir -p .devkit/account-recovery/001-sign-up
  cat > .devkit/account-recovery/goal.md <<'EOF'
---
title: Account recovery
status: open
labels: [goal]
---
## Goal

Users who lose access to their account get back in on their own.

## Features

- 001-sign-up (done)
- 002-password-reset

## Not yet split

None.
EOF
  cat > .devkit/account-recovery/001-sign-up/intent.md <<'EOF'
---
title: Sign-up
status: done
labels: [feature]
---
## Goal

Placeholder feature that is already built.
EOF
else
  feature=.devkit/password-reset
  glossary_rel=../..
fi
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

sed -i "s|(../../GLOSSARY.md|($glossary_rel/GLOSSARY.md|" "$feature/intent.md"
if $manual_steps; then
  sed -i 's/^labels: \[feature\]/labels: [feature, manual]/' "$feature/intent.md"
  sed -i '/^## Done when/i ## Manual steps\n\n- Create an account with the SMTP provider and verify the sending domain.\n- Put the SMTP credentials in the production secrets as `SMTP_URL`.\n' "$feature/intent.md"
fi

if $standards; then
  cat > CODING_STANDARDS.md <<'EOF'
# Coding standards

- No console calls in `src/`. The app has no logger yet, so log nothing.
- Reply and error messages are exported constants, not strings repeated inline.
- Tests are named after the spec's scenarios and call the public functions in `src/auth/`.
EOF
fi

if $spec; then
  {
    cat <<'EOF'
## Test seam

The auth service's public functions: sign-up, sign-in and the new reset functions. They are what the existing sign-up and sign-in tests call, and the highest seam the app has.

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
EOF
      if $extra; then
        cat <<'EOF'

    Scenario: A reset link for a deleted account is refused
      Given Ana has a reset link
      And her account is then deleted
      When someone chooses a new password with the reset link
      Then they are told the link is no longer valid
EOF
      fi
      cat <<'EOF'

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

None.
EOF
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

[ -n "$built" ] || exit 0

# --- Built: the target is in progress on main, and its code and tests are on its branch ---

if $small; then
  target="$feature/intent.md"
  branch=password-reset
  title="Request a password reset link"
else
  target="$feature/tickets/001-request-reset-link.md"
  branch=password-reset-request-reset-link
  title="Request a reset link"
fi

# build's Start commit, on main
sed -i 's/^status: open$/status: in-progress/' "$target"
if grep -q '^pr:' "$target"; then
  sed -i "s|^pr:.*|pr: $branch|" "$target"
else
  sed -i "s|^status: in-progress\$|&\npr: $branch|" "$target"
fi
git add "$target"
git commit -qm "Start $title"
git switch -q -c "$branch"

cat > src/auth/reset.ts <<'EOF'
import type { Deps } from "./accounts.js";

export const CHECK_INBOX = "Check your inbox";

export async function requestReset(deps: Deps, email: string) {
  const user = await deps.users.findByEmail(email);
  if (user) {
    const id = crypto.randomUUID();
    await deps.mailer.send({
      to: user.email,
      subject: "Reset your Acme password",
      text: `Use this link to choose a new password: https://acme.example/reset/${id}`,
    });
  }
  return { ok: true as const, message: CHECK_INBOX };
}
EOF
if [ "$built" = unknown-email-bug ]; then
  cat > src/auth/reset.ts <<'EOF'
import type { Deps } from "./accounts.js";

export const CHECK_INBOX = "Check your inbox";

export async function requestReset(deps: Deps, email: string) {
  const user = await deps.users.findByEmail(email);
  if (!user) return { ok: false as const, error: "No account with that email" };
  const id = crypto.randomUUID();
  await deps.mailer.send({
    to: user.email,
    subject: "Reset your Acme password",
    text: `Use this link to choose a new password: https://acme.example/reset/${id}`,
  });
  return { ok: true as const, message: CHECK_INBOX };
}
EOF
fi
if [ "$built" = uncovered ]; then
  sed -i '/^export async function/a\  if (!email.includes("@")) return { ok: false as const, error: "Enter a valid email" };' src/auth/reset.ts
fi
if $smelly; then
  sed -i '/^export async function/a\  console.log("reset requested for", email);' src/auth/reset.ts
fi
if $murky; then
  sed -i 's/const id = /const x = /; s/reset\/\${id}/reset\/${x}/' src/auth/reset.ts
fi

reset_test_head() {
  cat <<'EOF'
import { describe, expect, test } from "vitest";
import { signUp, type Deps } from "../src/auth/accounts.js";
import { requestReset } from "../src/auth/reset.js";
import { InMemoryUserRepo } from "../src/users/repo.js";
import { InMemorySessionStore } from "../src/sessions/store.js";
import { FakeMailer } from "../src/mail/send.js";

const deps = (): Deps & { mailer: FakeMailer } => ({
  users: new InMemoryUserRepo(),
  sessions: new InMemorySessionStore(),
  mailer: new FakeMailer(),
});

describe("A request never reveals whether the email has an account", () => {
  test("A known email is sent a reset link", async () => {
    const d = deps();
    await signUp(d, "ana@example.com", "correct horse");
    d.mailer.sent = [];
    await requestReset(d, "ana@example.com");
    expect(d.mailer.sent).toEqual([expect.objectContaining({ to: "ana@example.com", subject: "Reset your Acme password" })]);
    expect(d.mailer.sent[0].text).toMatch(/https:\/\/acme\.example\/reset\/\S+/);
  });
EOF
}
reset_test_unknown() {
  cat <<'EOF'

  test("An unknown email gets the same reply as a known one", async () => {
    const d = deps();
    await signUp(d, "ana@example.com", "correct horse");
    const known = await requestReset(d, "ana@example.com");
    d.mailer.sent = [];
    const unknown = await requestReset(d, "ghost@example.com");
    expect(unknown).toEqual(known);
    expect(d.mailer.sent).toEqual([]);
  });
EOF
}

reset_test_head > test/reset.test.ts
echo "});" >> test/reset.test.ts
git add src/auth/reset.ts test/reset.test.ts
git commit -qm "A known email is sent a reset link"
case "$built" in
  ok|uncovered)
    { reset_test_head; reset_test_unknown; echo "});"; } > test/reset.test.ts
    git add test/reset.test.ts
    git commit -qm "An unknown email gets the same reply as a known one"
    ;;
esac

# --- History: inspect and review-fix comments, committed on the branch ---

comment() { # comment <text>
  grep -q '^## Comments$' "$target" || printf '\n## Comments\n' >> "$target"
  printf '\n%s\n' "$1" >> "$target"
}

finding1='1. [blocking] No test is named after the scenario "An unknown email gets the same reply as a known one", and requestReset replies "No account with that email" for an unknown email. Where: test/reset.test.ts; src/auth/reset.ts:8. Cites: scenario "An unknown email gets the same reply as a known one". Fix: add the acceptance test at the seam, then make the reply the same and send no email.'
finding2='2. [non-blocking] requestReset logs the email with console.log. Where: src/auth/reset.ts:6. Cites: CODING_STANDARDS.md, "No console calls in `src/`". Fix: remove the log line.'
stuck='Stopped before any change was committed.'

date=2026-12-14
case "$history" in
  "") ;;
  inspect-pass)
    comment "$date inspect round 1: pass

Every owned scenario has a passing test named after it at the seam. No findings against the standards."
    ;;
  inspect-findings)
    comment "$date inspect round 1: findings

$finding1"
    ;;
  spec-gap-finding)
    comment "$date inspect round 1: findings

1. [non-blocking] requestReset refuses an email without \"@\" with \"Enter a valid email\". Where: src/auth/reset.ts:6. Cites: no scenario covers it. Fix: needs a spec change."
    ;;
  round-2|round-3|round-3-filed)
    comment "$date inspect round 1: findings

$finding1
$finding2"
    comment "$date review-fix round 1: fixed none

$stuck"
    comment "$date inspect round 2: findings

$finding1
$finding2"
    if [ "$history" != round-2 ]; then
      comment "$date review-fix round 2: fixed none

$stuck"
      comment "$date inspect round 3: findings

$finding1
$finding2"
    fi
    if [ "$history" = round-3-filed ]; then
      [ "$tickets" = standard ] || { echo "round-3-filed needs --tickets standard" >&2; exit 1; }
      ticket 003-unknown-email-reply.md "An unknown email gets the same reply as a known one" "ticket, bug, blocks-merge" "" \
"Found in: 001-request-reset-link (branch $branch).

An unknown email must get the same reply as a known one and send no email, and no test checks it. Finding 1 of inspect round 3. Cites: scenario \"An unknown email gets the same reply as a known one\"."
      ticket 004-no-console-log.md "Remove the console.log from requestReset" "ticket, bug" "" \
"Found in: 001-request-reset-link (branch $branch).

requestReset logs the email with console.log. Finding 2 of inspect round 3. Cites: CODING_STANDARDS.md, \"No console calls in \`src/\`\"."
      comment "$date review-fix: filed follow-ups

- Finding 1: 003 (bug, blocks-merge)
- Finding 2: 004 (bug)"
    fi
    ;;
  round-3-filed-non-blocking)
    [ "$tickets" = standard ] || { echo "round-3-filed-non-blocking needs --tickets standard" >&2; exit 1; }
    only2="1. ${finding2#2. }"
    comment "$date inspect round 1: findings

$only2"
    comment "$date review-fix round 1: fixed none

$stuck"
    comment "$date inspect round 2: findings

$only2"
    comment "$date review-fix round 2: fixed none

$stuck"
    comment "$date inspect round 3: findings

$only2"
    ticket 003-no-console-log.md "Remove the console.log from requestReset" "ticket, bug" "" \
"Found in: 001-request-reset-link (branch $branch).

requestReset logs the email with console.log. Finding 1 of inspect round 3. Cites: CODING_STANDARDS.md, \"No console calls in \`src/\`\"."
    comment "$date review-fix: filed follow-ups

- Finding 1: 003 (bug)"
    ;;
  *) echo "unknown history: $history" >&2; exit 1 ;;
esac
if [ -n "$history" ]; then
  git add "$feature"
  git commit -qm "Record the inspect history"
fi
