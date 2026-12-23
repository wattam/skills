---
name: pipeline
description: Run the development pipeline in interactive Pi sessions through Herdr. Decide batched findings, read the artifacts and continue interrupted stages in place.
disable-model-invocation: true
---

Start this skill now, without waiting for a further request.

Coordinate the work. Do not implement it yourself. Use Git read-only. Never edit the project or pipeline documents yourself.

## Inputs

- A feature or bug description as text or a file path. Required.
- Optional mode: `default`, `claude-mode`, `gpt-mode`, or `custom-mode`. It sets the model and thinking level per stage. Default: `default`.
- Optional model or thinking overrides for the whole run, a stage, or an individual invocation, in natural language. They apply with or without a mode. See `## Launch settings`.

## Start

- Run every stage in the current working directory where this skill was called. Resolve input file paths to absolute paths. Read the request and project instructions.
- Require a Herdr terminal, `hc`, `pi`, and Git. Resolve the seven ordinary `SKILL.md` files by name beside this installed skill's folder.
- Keep the request, spec folder, current stage, cycle, terminal addresses, session IDs, decisions and outstanding items in this conversation only. No run files, scheduler or helper scripts. Run one stage at a time. Do not leave two sessions working on the same files.

## Launch settings

Without a requested mode or override, omit both `--model` and `--thinking`. Do not inspect, capture, copy or enforce defaults. Each new Pi uses its current defaults. Never undo manual changes in a live session.

- `default`: both fields unset.
- `claude-mode`: `anthropic/claude-opus-5-6`, low throughout.
- `gpt-mode`: `openai/gpt-6.3-astra`, medium throughout.
- `custom-mode`: low for `anthropic/claude-opus-5-6`, medium for `openai/gpt-6.3-astra`. Use the following independent assignments:

| Invocation | Model |
| --- | --- |
| spec, plan | `anthropic/claude-opus-5-6` |
| cross-check before tests, test | `openai/gpt-6.3-astra` |
| cross-check after tests | `anthropic/claude-opus-5-6` |
| implement | `openai/gpt-6.3-astra` |
| review 1 | `openai/gpt-6.3-astra` |
| address-review 1 | `anthropic/claude-opus-5-6` |
| review 2 | `anthropic/claude-opus-5-6` |
| address-review 2 | `openai/gpt-6.3-astra` |

Apply explicit changes per field over the mode, most specific first (individual invocation, stage, whole run). Leave unspecified fields unchanged. `default` for a field clears its flag. Apply later instructions to upcoming launches. Never infer an address-review setting from review or vice versa.

For explicit model choices only, verify exact provider and model IDs with `pi --list-models`. Pause on unavailable or ambiguous settings. Never substitute a model, provider or effort.

## Stage sequence

Use a fresh interactive session for each numbered invocation, including each pass and cycle. Give `spec` the original request. Give all later stages the exact spec folder, relevant decisions and any applicable user constraints. Derive matching document names by replacing the trailing `SPEC.md`.

1. `spec`: require one `*-SPEC.md`. Choose another title rather than overwriting a different request. Prefer a fresh folder if later documents already exist. Never silently reuse or delete stale downstream work.
2. `plan`: require `*-PLAN.md`.
3. `cross-check`: explicitly override scope to **Spec vs Plan only**. Skip the test document, test files and both test axes. Do not pass a scope token as part of the folder path.
4. `test`: require test-first mode, test changes as applicable and `*-TEST.md`. Do not run tests here. Stop on a stale implementation report rather than switching modes.
5. `cross-check`: check all three axes, including the test document and actual tests.
6. `implement`: require sequential plan execution, acceptance checks and `*-IMPLEMENT.md`. A report for a blocked Step is not completion. Track failed and unverified criteria separately.
7. `review 1`: review the uncommitted changes, including untracked code. Require a complete `*-REVIEW.md` for issues. A confirmed clean review with no remaining report ends the loop.
8. `address-review 1`: only for a nonempty review. Use the decision procedure below. Require updated issue statuses, affected documents and verification results. No new report.
9. `review 2`: after the first address pass, run an independent review of the current uncommitted changes. Do not supply the first review's conclusions as instructions. Stop if clean.
10. `address-review 2`: only for a nonempty second review. End after this pass. Do not call fixes independently reviewed or run another cycle unless requested.

Run each cross-check once. Resolve its batches within that session. Require zero open findings and no matching `*-CROSS-CHECK.md` before advancing. Fixed or intentionally dropped findings do not require another pass.

## Start and monitor a session

Generate a fresh UUID for Pi and a short unique terminal name per invocation. Set `cwd` to the directory where this skill was called. Launch Pi without the prompt, wait until it is ready, then send the prompt:

```sh
hc run --bg --json --cwd "$cwd" --name "$name" -- pi --session-id "$uuid"
hc wait <address>
hc send --wait <address> "$prompt"
```

Append only requested `--model <provider/id>` and `--thinking <level>` flags to the `pi` command. Record the returned address. Do not use print mode. Send only once the status is `idle`. Do not pass the prompt in `hc run`: `hc wait` then returns before the task starts. Pass the prompt as one safely quoted argument, never as shell source. Use the absolute installed skill path in the prompt.

Sessions are children of your terminal and end when it ends.

Start the prompt with `Read and execute <absolute SKILL.md path> now with the following input and invocation-specific overrides.` Include the input, scope and these instructions in **every** launch:

> Follow the skill except where these instructions override its interview, approval and finding resolution rules. Work only on this stage. Do not delegate. Use Git read-only.
>
> Investigate before asking. Collect all currently discoverable gaps, conflicts, findings and approvals into one numbered batch instead of handling them one at a time. Include evidence, locations, impact and a recommendation when supported. Do not decide or apply a resolution yourself. End the turn with `QUESTIONS` and wait for my answers. Do not ask an empty batch. Only raise another batch for newly uncovered items.
>
> Apply my numbered answers together, respecting the skill's editing limits and execution order. Reflect agreed decisions in the relevant existing document sections. Stop if evidence contradicts an answer. For review, batch questions about unmapped changes first. Report actual defects together in the review document without fixing them. This report is the defect batch; do not wait for approval to write it. For address-review, validate all issues first and present proposed dispositions in one batch before making any edits, including status changes. This overrides the instruction to fix directly without asking.
>
> Finish with `DONE` and the skill's summary, all created, edited or deleted paths, check results and unresolved items. If unable to finish, use `BLOCKED` and explain why. Never describe incomplete work as complete.

Do not explain the orchestration, terminal transport or identities of the participants. Use ordinary instructions and replies. Never require the stage to run `hc`.

- `hc send --wait` and `hc wait <address>` return when the turn ends. One wait per tool call. Never loop, sleep or poll. The default limit is 180 seconds. Change it with `--timeout <seconds>` and keep your shell tool's timeout above it.
- On `reason: timeout`, the session is still running. Check `hc get <address>`, then continue with `hc wait <address>`. On `reason: message`, end the tool call to receive the message. Distinguish unrelated notifications from a completed turn.
- `idle` and `done` both mean that no turn is running. `turn` in `hc get <address>` counts completed turns. `turn: 0` means that the first turn has not completed.
- On `not_started` or a failed send, read the screen before resending. The text may have arrived.
- On `error`, read the screen for the cause. Handle quota exhaustion per `## Interruption and finish`. Otherwise ask the same session to continue, or report the blocker to me.
- If a stage leaves its scope, stop its turn with `hc interrupt <address>`, then send a correction to the same session.
- If the status is `blocked`, or still null after a timeout, read the screen with `hc read --lines 0 <address>`. For a project trust, login, setup or permission dialog, report the terminal and the exact request to me. Let me answer it in that terminal. Then wait again.
- Use status and the latest reply only. If needed, read `hc read --lines 0 <address>` and expand just enough with `hc read --lines <count> <address>` to capture the complete reply. History is available only after the turn ends. While the status is `working`, `blocked` or `error`, only the visible screen is returned. Do not stream output, load session histories or routinely read reasoning and tool calls. Investigate earlier context only to resolve a specific ambiguity or failure.
- After each turn that produces files, **read every new or modified pipeline document in full**, including revisions to earlier documents, even when the summary is clear. Check the folder directly for changes and deletions. Read generated or edited source and test outputs too. Use chunks for long files. Do not replace artifact reads with terminal summaries. Verify the expected outputs before advancing. Ask the same session to correct missing or inconsistent results.
- Report each completed stage in one short line. Do not narrate waits. Keep finished sessions idle. Do not end a session without permission. With permission, run `hc kill <address>`, then `hc rm <address>`. Never touch terminals you did not start.

## Decide batches

1. Read the entire batch and relevant outputs. Check the request, prior answers, project conventions and cited evidence. Resolve related items consistently. Decide routine technical questions yourself. Do not rubber-stamp recommendations or ask the stage to choose.
2. For each issue, choose a concrete action or an evidence-backed reason not to act. For address-review, distinguish fix, already fixed, invalidated and unresolved. Require verification before marking fixed. Never change requirements to make a finding disappear.
3. Ask me only for unresolved choices that materially affect intent, scope or risk, or require my authorization. Batch those questions too. Never authorize dependency installation, environment changes or destructive actions on my behalf. Preserve my answers exactly and distinguish them from your decisions.
4. Send one numbered reply covering the whole batch to the same session with `hc send --wait <address> "$answers"`. Include a clear instruction to continue. If delivery is uncertain, check before resending. Never force input past a permission dialog. Check the resulting files. Do not advance past a blocker.

## Interruption and finish

Quota exhaustion is a pause, not a new invocation. Report the stage and terminal. Leave the session intact. Wait for me to restore access, change the model myself or request continuation. Never switch automatically. On resume check `hc get <address>` first. If already working, wait. If finished, collect the result. Otherwise ask the same session to verify partial edits and in-flight commands, then continue from the first incomplete action without replaying completed work.

If the process exited, verify no worker is still active and reopen the saved session from the same directory with `pi --session <uuid>` under `hc run --bg`. Wait for readiness before sending the continuation instruction. Do not repeat the original task or reapply launch flags. If the session cannot be recovered, ask before starting over. Never equate an idle terminal, an error or a missing report alone with success.

Finish with the spec folder, artifact paths, decisions, test and acceptance results, review cycles, outstanding issues and blockers. Distinguish a clean review from reaching the cycle limit. If interrupted, state the last verified stage and what is needed to continue.
