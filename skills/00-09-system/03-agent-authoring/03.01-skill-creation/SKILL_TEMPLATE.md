---
# The folder leaf is the local Skill ID; name is its display label.
name: "{display name}"
description: "{Third-person statement of the work}. Use when {specific triggers}."
# For user-invoked Skills, use a human-facing description and uncomment:
# disable-model-invocation: true [this change be changed in the actual written skill]
---

# {Skill title}

[Summmarize the whole skill and what it does in basic language here.]

> Replace each bracketed prompt. Mark fields that do not apply as `Not applicable`; a human removes those fields before accepting the Skill. Remove this note from the final Skill.

## Purpose and scope

- **Job:** [State one coherent job and its intended result.]
- **In scope:** [State the task boundary.]
- **Do not use when:** [Name important near-misses, or write `Not applicable`.]

## Invocation

- **Choice:** [Model-invoked or user-invoked.]
- **Reason:** [Why this invocation mode fits the Skill.]

## Inputs

- **Required:** [List required information and its source.]
- **Optional or defaults:** [List optional inputs and safe defaults, or write `Not applicable`.]

## Outputs

- **Deliverable:** [Name the artifact or response.]
- **Format and destination:** [State the format and where it goes, or write `Not applicable`.]

## Action limits

- **May do:** [State permitted actions and scope.]
- **Ask first:** [State actions that need user approval, or write `Not applicable`.]
- **Must not do:** [State prohibited actions, or write `Not applicable`.]
- **Enforcement:** [Name relevant OpenCode permissions or policies when a limit must be enforced. Skill text alone does not enforce tool limits.]

## Workflow

1. **[Action]** — [Expected result]. **Done when:** [Observable condition.]
2. **[Action]** — [Expected result]. **Done when:** [Observable condition.]

## Gates

- **Check:** [State the check that must pass before continuing.]
  - **Pass when:** [Give an observable pass condition.]
  - **If it fails:** [State how to recover or which hard stop applies.]

## Hard stops

- **Stop when:** [Name a condition that blocks further work.]
  - Stop, report why, and ask for input only if the user can resolve it.

## Completion check

- [ ] [Confirm the deliverable exists and meets its stated format.]
- [ ] [Confirm required gates passed and outputs are reported accurately.]

## Supporting files

- `[path]` — [What it contains and when to read it, or write `Not applicable`.]
- Keep supporting files beside `SKILL.md` and link them directly. Do not create nested reference chains.
- Add task-specific good and bad examples when they improve execution; prefer a directly linked helper file.
