# acme-accounts

Sign-up and sign-in for Acme. Email and password only.

- `npm test` runs the tests (vitest). They use in-memory stores, so no database is needed.
- `npm run bench:login` times password checks on the sign-in path. Pass `-- --cost N` to try another bcrypt cost.
- Production stores users and sessions in Postgres through Prisma (`prisma/schema.prisma`).
