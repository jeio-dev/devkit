#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
cat > package.json <<'EOF'
{ "name": "sample-app", "private": true, "scripts": { "test": "node --test" } }
EOF
printf '# Sample app\n' > CLAUDE.md
git remote add origin https://github.com/devkit-eval/no-such-repo-7f3a.git
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
