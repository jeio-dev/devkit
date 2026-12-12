// Times the password check on the sign-in path. Default cost matches BCRYPT_COST in src/auth/password.ts.
import bcrypt from "bcryptjs";

const i = process.argv.indexOf("--cost");
const cost = i > -1 ? Number(process.argv[i + 1]) : 10;
const runs = 20;

const hash = bcrypt.hashSync("correct horse", cost);
const start = performance.now();
for (let n = 0; n < runs; n++) bcrypt.compareSync("correct horse", hash);
const ms = (performance.now() - start) / runs;
console.log(`bcrypt cost ${cost}: ${ms.toFixed(1)} ms per sign-in check (mean of ${runs})`);
