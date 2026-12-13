#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
cat > package.json <<'EOF'
{ "name": "sample-app", "private": true, "scripts": { "test": "vitest run", "typecheck": "tsc --noEmit" } }
EOF
printf '{ "name": "sample-app", "lockfileVersion": 3, "requires": true, "packages": {} }\n' > package-lock.json
printf '# Sample app\n' > CLAUDE.md
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
