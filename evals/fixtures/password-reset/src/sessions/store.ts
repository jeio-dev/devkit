export type Session = { id: string; userId: string; expiresAt: Date };

const SESSION_HOURS = 24 * 14;

export interface SessionStore {
  create(userId: string, now?: Date): Promise<Session>;
}

export class InMemorySessionStore implements SessionStore {
  sessions: Session[] = [];

  async create(userId: string, now = new Date()) {
    const session = {
      id: crypto.randomUUID(),
      userId,
      expiresAt: new Date(now.getTime() + SESSION_HOURS * 3600_000),
    };
    this.sessions.push(session);
    return session;
  }
}
