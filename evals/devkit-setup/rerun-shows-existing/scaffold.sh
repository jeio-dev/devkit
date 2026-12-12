#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
cat > package.json <<'EOF'
{ "name": "sample-app", "private": true, "scripts": { "test": "node --test" } }
EOF
printf '# Sample app\n\n## Devkit\n\nWork is tracked in local files under `.devkit/`. For any goal, feature, ticket or spec work, load the `tracker` skill. Devkit settings are in `.devkit/config.yml`.\n' > CLAUDE.md
mkdir -p .devkit/sign-in-copy
printf 'tracker: local\ninstructions: CLAUDE.md\ntest: npm test\ndefault_branch: main\n' > .devkit/config.yml
printf '<!-- devkit tracker template: local, version 1 -->\n# Tracker: local files\n' > .devkit/tracker.md
cat > .devkit/sign-in-copy/intent.md <<'EOS'
---
title: Fix sign-in error copy
status: open
labels: [feature]
---
EOS
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
