#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
destination="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}/skills"

mkdir -p -- "$destination"

find development-pipeline agent-pipeline utility -type f -name SKILL.md -print0 |
    while IFS= read -r -d '' skill_file; do
        cp -R -- "${skill_file%/*}" "$destination/"
    done

# "default" is a symlink to the active Blood toolchain.
blood_skill="${BLOOD_HOME:-$HOME/.blood}/default/share/skill"
if [[ -f "$blood_skill/SKILL.md" ]]; then
    rm -rf -- "$destination/blood"
    cp -R -- "$blood_skill" "$destination/blood"
fi
