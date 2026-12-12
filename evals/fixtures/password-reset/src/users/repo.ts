export type User = { id: string; email: string; passwordHash: string };

export interface UserRepo {
  findByEmail(email: string): Promise<User | null>;
  create(email: string, passwordHash: string): Promise<User>;
}

export class InMemoryUserRepo implements UserRepo {
  private users = new Map<string, User>();

  async findByEmail(email: string) {
    return this.users.get(email.toLowerCase()) ?? null;
  }

  async create(email: string, passwordHash: string) {
    const user = { id: crypto.randomUUID(), email: email.toLowerCase(), passwordHash };
    this.users.set(user.email, user);
    return user;
  }
}
