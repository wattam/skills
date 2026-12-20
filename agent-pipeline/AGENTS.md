## What this category is

`pipeline` coordinates the ordinary skills in `../development-pipeline/`. Keep the stage skills independent. Put invocation-specific scope, batching and decision overrides in the launcher prompt, not in stage copies.

Keep the skill self-contained. Use interactive Pi sessions through `hc`. No helper scripts or persisted run state. Keep review and address-review settings independent per cycle. Never pin defaults or add automatic fallback.
