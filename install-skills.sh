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

# "default" is a symlink to the active Blood toolchain.
blood_skill="${BLOOD_HOME:-$HOME/.blood}/default/share/skill"
if [[ -f "$blood_skill/SKILL.md" ]]; then
    for destination in "$pi_destination" "$claude_destination"; do
        rm -rf -- "$destination/blood"
        cp -R -- "$blood_skill" "$destination/blood"
    done
fi
