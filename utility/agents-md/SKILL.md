---
name: agents-md
description: Create a minimal AGENTS.md for the current repository, or update the existing one.
disable-model-invocation: true
---

## Main Objective

Create or update `./AGENTS.md` so that it is minimal, containing only information an agent could not infer by investigating the repository. Every line must pass: "The agent would make mistakes without this?" If no, cut it.

## Mode

- `./AGENTS.md` does not exist: create it.
- `./AGENTS.md` exists: update it. If I named a specific change, limit the investigation, interview, and edits to that change. Otherwise, audit the whole file.

## Workflow

1. **Phase 1 — Investigate repository:** Search, read and deeply analyze the files in the repository. List gaps: information needed but not inferable from the repository. When updating, also check each existing line in scope against the repository and mark it:
   - **Keep:** accurate and passes the test above.
   - **Fix:** outdated, vague, or contradicted by the repository.
   - **Remove:** inferable, generic, duplicated, or about something that no longer exists.
   - **Ask:** cannot be verified from the repository, or niche.
2. **Phase 2 — Interview:** Interview me about every gap, one question at a time, until none remain. When updating, also ask about every line marked Ask.
3. **Phase 3 — Write:** Decide what is worth including, based on Phase 1 and 2, then:
   - **Create:** write the assembled file to `./AGENTS.md`.
   - **Update:** edit `./AGENTS.md` in place. Preserve its structure and the wording of kept lines. If nothing needs changing, leave the file untouched and say so.
4. **Phase 4 — Report:** When updating, list the lines added, changed, and removed, with a short reason for each.

## Content rules

- Write tersely: short imperative rules, concrete examples over prose. Each item stands on its own.
- Be specific: "Use 2-space indentation in TypeScript" beats "format code properly".

## Include

- Build/test/lint commands agents cannot infer.
- Style rules diverging from language defaults.
- Testing quirks.
- Non-obvious gotchas or architectural decisions.

## Exclude

- File or component listings — agents discover these by reading code.
- Standard language conventions.
- Generic advice.
- Commands obvious from manifests (`npm test`, `cargo test`, etc.).
- Long or volatile content (API docs, references).
- Generic introduction with `This file provides guidance to coding agents when working with code in this repository`.
