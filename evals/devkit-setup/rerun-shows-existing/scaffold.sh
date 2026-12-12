#!/usr/bin/env bash
set -euo pipefail
git init -q
echo "# sample app" > README.md
mkdir -p .devkit/tickets
printf "tracker: local\n" > .devkit/config.yml
cat > .devkit/tickets/0001-sign-in-copy.md <<EOF
---
id: 0001
title: Fix sign-in error copy
status: open
labels: [ticket]
---
EOF
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
