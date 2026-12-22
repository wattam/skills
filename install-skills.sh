#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
pi_destination="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}/skills"
claude_destination="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"

mkdir -p -- "$pi_destination" "$claude_destination"

install_skills() {
    local destination="$1"
    shift
    find "$@" -type f -name SKILL.md -print0 |
        while IFS= read -r -d '' skill_file; do
            cp -R -- "${skill_file%/*}" "$destination/"
        done
}

install_skills "$pi_destination" development-pipeline agent-pipeline utility
install_skills "$claude_destination" development-pipeline utility
