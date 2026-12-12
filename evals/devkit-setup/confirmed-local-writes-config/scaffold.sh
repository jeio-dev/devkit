#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
cat > package.json <<'EOF'
{ "name": "sample-app", "private": true, "scripts": { "test": "node --test" } }
EOF
printf '# Sample app\n\nRun `npm test` before committing.\n' > CLAUDE.md
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
