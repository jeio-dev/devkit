#!/usr/bin/env bash
# Adds the password-reset feature after its first ticket merged, as debrief/proposes-routed-changes-and-waits does. Needs Bash for git.
set -euo pipefail
"$(dirname "$0")/../proposes-routed-changes-and-waits/scaffold.sh"
