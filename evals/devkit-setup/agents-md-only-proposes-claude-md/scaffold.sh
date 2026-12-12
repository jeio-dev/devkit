#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
cat > package.json <<'EOF'
{ "name": "sample-app", "private": true, "scripts": { "test": "node --test" } }
EOF
printf '# Agents\n\nRun `npm test` before committing.\n' > AGENTS.md
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
