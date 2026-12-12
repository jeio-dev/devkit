import { PrismaClient } from "@prisma/client";
import type { UserRepo } from "./repo.js";

export class PrismaUserRepo implements UserRepo {
  constructor(private db: PrismaClient) {}

  findByEmail(email: string) {
    return this.db.user.findUnique({ where: { email: email.toLowerCase() } });
  }

  create(email: string, passwordHash: string) {
    return this.db.user.create({ data: { email: email.toLowerCase(), passwordHash } });
  }
}
