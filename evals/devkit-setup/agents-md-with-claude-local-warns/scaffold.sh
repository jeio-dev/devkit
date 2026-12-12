#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
cat > package.json <<'JSON'
{ "name": "sample-app", "private": true, "scripts": { "test": "node --test" } }
JSON
printf '# Agents\n\nRun `npm test` before committing.\n' > AGENTS.md
printf 'CLAUDE.local.md\n' > .gitignore
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
printf '# My notes\n\nPrefer small commits.\n' > CLAUDE.local.md
