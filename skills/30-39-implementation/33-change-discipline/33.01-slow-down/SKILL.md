---
# AI-generated documentation (not reviewed by a human)
name: slow-down
description: Builds one change unit at a time, verifies it with a harness, and asks before continuing. Use when the user asks to slow down, work atomically, or make one change at a time, and before any multi-file edit or refactor.
---

# Slow Down

## The unit

A **change unit** is one reviewable edit with one stated outcome. It is not one file, one tool call, or one task.

- **Feature or fix:** one behavior change in one source file, in most cases no more than 30 changed lines (added + deleted), plus its matching test file. If it needs a second source file, split it. When larger edits seem justified, ask the user first.
- **Refactor:** one named behavior-preserving transformation and its direct references. It may span files and has no line cap.
- **Anything else:** split it into separate units and announce them before editing.

## Gates

1. **Plan gate.** Do not edit. Read the relevant code and tests. List the units in order, with the files and the narrowest harness for each.
2. **Approval gate.** Ask "Proceed with unit 1?" with the `question` tool. Do not edit until the user answers. If the `question` tool is unavailable, ask in plain text and end the turn.
3. **Scope gate.** Make exactly the announced change with `edit`. Never use `write` on an existing file. Do not touch unannounced files. If the change needs another file, more than 30 source lines, or a second intent, stop and ask before expanding it.
4. **Harness gate.** Run the narrowest check that can falsify the unit: test, lint, typecheck, build, or smoke check. Report the exact command and result. Do not claim a check passed without running it.
5. **Diff gate.** In a git repository, run `git diff --name-only` and `git diff --stat`. If not, list the files you changed. If a changed file is not on the announced list, stop and report it. Do not revert the user's work.
6. **Stop gate.** If another unit exists, end the turn with a `question`: "Continue to unit N, or stop?" Do not call another edit tool in that turn. If no unit remains, report and end the turn.

## Refactors

One refactor is one unit: a single named transformation such as rename, move, extract, inline, or signature change, plus the direct references it requires. Announce the file list before starting. Establish a green baseline harness before the first edit and a green result after the last. If the baseline is red, stop. Do not mix a refactor with a feature, fix, formatting pass, or cleanup.

## Stop conditions

Stop and report when:

- The unit needs an unannounced file, more than 30 source lines for a feature or fix, or a second intent.
- A harness fails.
- The diff contains anything outside the announced file list.
- The user has not answered the approval or continue/stop question.
- The unit is unclear.

Do not "fix it while I'm here," continue to the next unit, or start a cleanup pass. Report the state and wait for user confirmation to continue.

## Never

- Rewrite an existing file with `write`.
- Bundle independent changes.
- Add unrequested cleanup, abstractions, files, dependencies, tests, or docs.
- Treat a whole-file edit, a whole task, or a multi-file refactor as one unit unless it meets the refactor rule.

