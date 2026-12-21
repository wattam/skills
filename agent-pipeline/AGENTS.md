## What this category is

`pipeline` coordinates the ordinary skills in `../development-pipeline/` through `hc`. It runs in Pi or Claude Code and launches interactive sessions of either. It is harness-specific. The harness-agnostic rule in `../AGENTS.md` does not apply to it.

Keep the stage skills independent. Put invocation-specific scope, batching and decision overrides in the launcher prompt, not in stage copies.

Keep the skill self-contained. No helper scripts or persisted run state. Keep review and address-review settings independent per cycle. Never add automatic fallback.

Each harness has one bound model and effort, defined in `## Launch settings` of the skill. `default` mode never pins them. Update the `## Modes` table in `README.md` when a profile or mode changes.
