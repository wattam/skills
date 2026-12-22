# Interactive development pipeline

Install the skills with the [repository installer](../README.md). Run in Pi inside Herdr. Every stage runs in the directory where you call `/pipeline`.

```text
/pipeline Add a nightly job that archives promotions older than 90 days
/pipeline custom-mode: Implement the feature described in request.md
/pipeline gpt-mode, but use high effort for review 2 only: Fix the duplicate invoice bug
```

Use `/skill:pipeline` without the short-command extension.

Each invocation uses a fresh interactive session: spec, plan, spec-plan cross-check, test, full cross-check, implement, then up to two independent review and address-review pairs. A clean review ends the run. The coordinator reads the outputs, answers batches of questions and asks you only for necessary decisions or approvals.

Pi defaults apply at launch unless you specify settings. `claude-mode` uses Opus 5.6 at low effort and `gpt-mode` uses GPT-6.3 Astra at medium effort. `custom-mode` uses Opus 5.6 at low effort for spec, plan, the full cross-check, address-review 1 and review 2, and GPT-6.3 Astra at medium effort for the spec-plan cross-check, test, implement, review 1 and address-review 2. You can override any stage or individual pass.

On quota exhaustion, restore access or change the model in the affected terminal, then tell the coordinator to continue. It never switches automatically. Keep the coordinator session open. There is no independent scheduler or saved pipeline state.
