import { describe, expect, test } from "vitest";
import { signIn, signUp, type Deps } from "../src/auth/accounts.js";
import { InMemoryUserRepo } from "../src/users/repo.js";
import { InMemorySessionStore } from "../src/sessions/store.js";
import { FakeMailer } from "../src/mail/send.js";

const deps = (): Deps & { mailer: FakeMailer } => ({
  users: new InMemoryUserRepo(),
  sessions: new InMemorySessionStore(),
  mailer: new FakeMailer(),
});

describe("sign-up", () => {
  test("creates an account and sends a welcome email", async () => {
    const d = deps();
    const result = await signUp(d, "Ana@example.com", "correct horse");
    expect(result.ok).toBe(true);
    expect(d.mailer.sent).toEqual([expect.objectContaining({ to: "ana@example.com", subject: "Welcome to Acme" })]);
  });

  test("rejects a short password", async () => {
    expect(await signUp(deps(), "ana@example.com", "short")).toEqual({ ok: false, error: "Password must be at least 8 characters" });
  });

  test("rejects an email that is already registered", async () => {
    const d = deps();
    await signUp(d, "ana@example.com", "correct horse");
    expect(await signUp(d, "ana@example.com", "another one")).toEqual({ ok: false, error: "Email already registered" });
  });
});

describe("sign-in", () => {
  test("right password starts a session", async () => {
    const d = deps();
    await signUp(d, "ana@example.com", "correct horse");
    const result = await signIn(d, "ana@example.com", "correct horse");
    expect(result.ok).toBe(true);
  });

  test("wrong password is refused", async () => {
    const d = deps();
    await signUp(d, "ana@example.com", "correct horse");
    expect(await signIn(d, "ana@example.com", "wrong horse")).toEqual({ ok: false, error: "Wrong email or password" });
  });
});
