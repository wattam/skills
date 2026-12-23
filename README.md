# Skills

A collection of agent skills grouped into categories. Each skill is user-invoked only (`disable-model-invocation: true`). Invoke them as slash commands, e.g. `/spec`, `/init-agents-md`.

Each skill is a folder whose only file is `SKILL.md` — the full instructions the agent follows when you invoke it. To change a skill's behavior, edit its markdown.

## Installation

On macOS or Linux:

```bash
./install-skills.sh
```

On Windows, run from PowerShell:

```powershell
.\install-skills.ps1
```

Both scripts copy the skills into the Pi and Claude Code skills directories. `agent-pipeline/` skills are Pi only and are not copied to Claude Code.

| Agent | macOS or Linux | Windows | Override |
| --- | --- | --- | --- |
| Pi | `~/.pi/agent/skills` | `%USERPROFILE%\.pi\agent\skills` | `$PI_CODING_AGENT_DIR/skills` |
| Claude Code | `~/.claude/skills` | `%USERPROFILE%\.claude\skills` | `$CLAUDE_CONFIG_DIR/skills` |

If [Blood](https://github.com/anomalyco/blood) is installed, both scripts also install its bundled skill as `blood` for both agents, replacing any existing `blood` skill. The skill comes from the active Blood version:

- macOS or Linux: `${BLOOD_HOME:-~/.blood}/default/share/skill`
- Windows: `share\blood\skill` under the install root of the `blood.exe` on `PATH`, else under `%LOCALAPPDATA%\Programs\Blood`

Re-run the relevant script after editing a skill or updating Blood to pick up changes.

## Categories

Each category has its own `README.md` (usage) and `AGENTS.md` (authoring conventions):

- **`development-pipeline/`** — skills that form one feature-development workflow (spec → plan → test → cross-check → implement → review → address-review). See `development-pipeline/README.md`.
- **`agent-pipeline/`** - `/pipeline` runs the ordinary development skills in interactive Pi sessions through Herdr. See `agent-pipeline/README.md`.
- **`utility/`** — standalone skills, each doing one self-contained job. See `utility/README.md`.

See `AGENTS.md` for the conventions shared across every skill.

## License

This repository is licensed under the [MIT License](LICENSE).
