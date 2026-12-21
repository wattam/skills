# Interactive development pipeline

Install the skills with the [repository installer](../README.md). Run in Pi or Claude Code inside Herdr. Every stage runs in the directory where you call `/pipeline`.

```text
/pipeline Add a nightly job that archives promotions older than 90 days
/pipeline custom-mode: Implement the feature described in request.md
/pipeline gpt-mode, but use high effort for review 2 only: Fix the duplicate invoice bug
```

In Pi, use `/skill:pipeline` without the short-command extension.

Each invocation uses a fresh interactive session: spec, plan, spec-plan cross-check, test, full cross-check, implement, then up to two independent review and address-review pairs. A clean review ends the run. The coordinator reads the outputs, answers batches of questions and asks you only for necessary decisions or approvals.

On quota exhaustion, restore access or change the model in the affected terminal, then tell the coordinator to continue. It never switches automatically. Keep the coordinator session open. There is no independent scheduler or saved pipeline state.

## Modes

| Mode | Stage sessions |
| --- | --- |
| none (`default`) | The harness you call `/pipeline` from, with its configured model and effort |
| `claude-mode` | Claude Code with Opus 5.6, low effort |
| `gpt-mode` | Pi with GPT-6.3 Astra, medium effort |
| `custom-mode` | Both, with the settings above. Claude Code: spec, plan, full cross-check, address-review 1, review 2. Pi: spec-plan cross-check, test, implement, review 1, address-review 2 |

You can override the harness, model or effort of any stage or individual pass.

`custom-mode` needs both harnesses set up. Before using Claude Code stages, complete its first-run setup and trust the project folder. Answer permission dialogs in the stage terminal.
