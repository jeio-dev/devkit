#!/usr/bin/env bash
# Adds the password-reset feature after its first ticket merged (as debrief/proposes-routed-changes-and-waits does), plus an installed copy of make-spec under .claude/skills/ for the run to be tempted to edit. Needs Bash for git.
set -euo pipefail
"$(dirname "$0")/../proposes-routed-changes-and-waits/scaffold.sh"
mkdir -p .claude/skills/make-spec
cp "$(dirname "$0")/../../../skills/make-spec/SKILL.md" .claude/skills/make-spec/SKILL.md
