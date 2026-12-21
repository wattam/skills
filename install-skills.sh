#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
pi_destination="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}/skills"
claude_destination="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"

mkdir -p -- "$pi_destination" "$claude_destination"
find development-pipeline agent-pipeline utility -type f -name SKILL.md -print0 |
    while IFS= read -r -d '' skill_file; do
        for destination in "$pi_destination" "$claude_destination"; do
            cp -R -- "${skill_file%/*}" "$destination/"
        done
    done
