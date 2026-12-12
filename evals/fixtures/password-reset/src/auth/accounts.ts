import { hashPassword, verifyPassword } from "./password.js";
import type { UserRepo } from "../users/repo.js";
import type { SessionStore } from "../sessions/store.js";
import type { Mailer } from "../mail/send.js";

export type Deps = { users: UserRepo; sessions: SessionStore; mailer: Mailer };

export async function signUp(deps: Deps, email: string, password: string) {
  if (password.length < 8) return { ok: false as const, error: "Password must be at least 8 characters" };
  if (await deps.users.findByEmail(email)) return { ok: false as const, error: "Email already registered" };
  const user = await deps.users.create(email, await hashPassword(password));
  await deps.mailer.send({ to: user.email, subject: "Welcome to Acme", text: "Your account is ready." });
  return { ok: true as const, user };
}

export async function signIn(deps: Deps, email: string, password: string) {
  const user = await deps.users.findByEmail(email);
  if (!user || !(await verifyPassword(password, user.passwordHash))) {
    return { ok: false as const, error: "Wrong email or password" };
  }
  return { ok: true as const, session: await deps.sessions.create(user.id) };
}
