#!/usr/bin/env bash
# Adds the request-a-reset-link feature as a git repo on main, then the earlier unfinished work on branch password-reset (scenario 1 done, scenario 2's test failing). The run needs Bash.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
"$(dirname "$0")/../../fixtures/add-password-reset-feature.sh" --glossary --small --spec --git
# Adds the earlier, unfinished work: scenario 1 is done and committed on branch password-reset,
# and scenario 2's test is written and failing because the code replies differently for an unknown email.
git checkout -q -b password-reset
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
cat > test/reset.test.ts <<'EOF'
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
});
EOF
git add -A
git commit -qm "A known email is sent a reset link"
cat > test/reset.test.ts <<'EOF'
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

  test("An unknown email gets the same reply as a known one", async () => {
    const d = deps();
    await signUp(d, "ana@example.com", "correct horse");
    const known = await requestReset(d, "ana@example.com");
    d.mailer.sent = [];
    const unknown = await requestReset(d, "ghost@example.com");
    expect(unknown).toEqual(known);
    expect(d.mailer.sent).toEqual([]);
  });
});
EOF
