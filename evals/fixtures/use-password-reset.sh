#!/usr/bin/env bash
# Copies the password-reset fixture into the current directory (the eval run's working directory).
# A case's scaffold.sh calls this first. The copy skips node_modules: the runner refuses hard-linked files.
set -euo pipefail
src="$(cd "$(dirname "${BASH_SOURCE[0]}")/password-reset" && pwd)"
tar -C "$src" --exclude=node_modules -cf - . | tar -xf -
