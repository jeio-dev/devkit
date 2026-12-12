#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
printf '# Sample app\n' > CLAUDE.md
cat > package.json <<'EOS'
{ "name": "sample-app", "private": true, "scripts": { "test": "echo \"Error: no test specified\" && exit 1" } }
EOS
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
