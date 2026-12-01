<!-- AI-generated documentation (not reviewed by a human) -->
# Handoff — Rewrite `maintenance-reminder.sh` (implementation phase)

**Date:** 2026-11-30
**Repository:** `/home/cody/Scripts`
**Current state:** Design agreed; Plan mode only; no repository files changed.

## Goal

Rewrite `local/maintenance-reminder.sh` as a free redesign. The user chose option C: the CLI, state protocol, and spec may change. The next session is implementation.

## Agreed design

Use plain terms: **record** (`last-reminder`), **pending mark** (`pending`), **due**, **not due**, **unknown**, **check**, **reset**, **target**, **access**.

Top-level algorithm:

```
main:
  settings = read_settings()
  now = clock()
  interval = to_seconds(settings.days)
  conditional_make_state_folder()

  target = "localhost"
  result = check(target, "file", now, interval)
  notify(target, result)

  if settings.server is set:
      target = settings.server
      result = check(target, "ssh", now, interval)
      notify(target, result)

  exit 0
```

- `target` is the address: `localhost` or an IP/hostname.
- `access` is `file` or `ssh`; it tells the check how to read and write state.
- `now` and `interval` are computed once in `main` and passed to each check.
- `conditional_make_state_folder` creates the folder only when absent; failure exits 1.

Check steps:

1. Read the record and the pending mark.
2. If the pending mark exists, return `DUE`.
3. If the record is missing or empty, write `now` and return `NOT DUE`.
4. If the record is not a valid time, return `UNKNOWN`.
5. If `now - record >= interval`, write the pending mark and return `DUE`.
6. Otherwise, return `NOT DUE`.

Notify one result per checked target: `DUE` normal urgency, `NOT DUE` low, `UNKNOWN` low. Do not notify from inside `check`.

Keep the two state files for now. They are shared with `local/arch-maintenance.sh` and `remote/arch-server-maintenance.sh`. A format change requires changing all three scripts and the specs.

## Decisions already made

- Free redesign; the spec may change (user option C).
- One `check` function for both targets; do not duplicate local/remote decision logic.
- `target` is the address; `access` is `file` or `ssh`.
- `now` and `interval` are computed once and passed to each check.
- `conditional_make_state_folder()` creates only when absent.
- Send the local notification before the server check.
- An empty record counts as missing. This unifies the current local/remote asymmetry.
- Keep the shared state protocol unless the user expands the scope.

## Open questions for the user

Resolve these before coding behavior:

1. State format: keep `last-reminder` + `pending`, or redesign? Recommendation: keep.
2. Notification policy: always notify, or only `DUE`/`UNKNOWN`? The current script always notifies.
3. First run: bootstrap the record and report `NOT DUE`, or report `UNKNOWN` until the first maintenance? The current script bootstraps.
4. `SERVER` default: `README.md` says remote checks are disabled by default; `local/config` sets a non-empty default. Which is correct?
5. SSH budget: the user deferred this (“I don’t know yet”). Recommendation: at most two calls — observe/bootstrap, then mark pending only when due.
6. Scope of “rewrite it ALL”: the reminder script only, or also the two maintenance scripts?
7. CLI details: reject unknown options? Add `--quiet` or `--dry-run`? What exit code should `UNKNOWN` produce?
8. `DAYS_DUE` upper bound and overflow policy.

## Verified defects and constraints

These were confirmed against the current script. Keep them in the test plan:

- `DAYS_DUE=08` crashes with `08: value too great for base`, then `INTERVAL: unbound variable`, exit 1. Parse values with base 10.
- With no config found, the script exits 1 with `STATE_DIR: unbound variable`, despite the documented defaults.
- An empty local `last-reminder` produces `UNKNOWN`, exit 0. An empty remote record is re-bootstrapped because local bootstrap checks `-f` and remote bootstrap checks `-s`.
- Worst case is four SSH calls per run.
- `REMOTE_STATUS` is dead state. The uncommitted `"disabled"` → `"ok"` edit has no observable effect.
- `README.md` contradicts `local/config` about the default `SERVER`.
- `doc/TEST_PLAN.md` scenario 14 expects “remote state missing”, but the code bootstraps missing remote state first.
- The working tree has one uncommitted change in `local/maintenance-reminder.sh`. The rewrite will likely replace it. Do not blindly revert user work.

## Implementation constraints

- Read `AGENTS.md`. The new rule: a behavior-free skeleton may be written before its spec; write the spec before filling in behavior.
- Update `spec/maintenance-reminder.spec.json` deliberately. Do not silently relax it. The user chose C, so a spec change is allowed, but it must be explicit.
- Preserve the shared state contract with `local/arch-maintenance.sh` (reset block near lines 817–826) and `remote/arch-server-maintenance.sh` (reset block near line 771).
- Follow the docblock conventions and the `AI-generated code (unreviewed by a human)` / `AI-generated documentation (not reviewed by a human)` markers.
- Use the existing harness: `bash tests/run.sh`, `tests/test_reminder.sh`, `tests/test-lib.sh`.
- Do not add dependencies. Keep the script self-contained unless the user asks for a shared config library.
- Verify with the harness and manual smoke checks.

## Suggested first steps

1. Confirm the open questions with the user.
2. Use `32.01-create-skeleton` to create the behavior-free structure: `main`, `check`, `notify`, and the state access functions.
3. Update the spec with `bash-suite-spec`.
4. Add failing behavior tests with `41.01-behavior-tdd`.
5. Fill in the skeleton with `32.02-implement-skeleton`, preserving the agreed structure and interfaces.
6. Implement one step at a time with `33.01-slow-down`; run `bash tests/run.sh` after each change.
7. Add docblocks with `71.01-code-docs`; run `42.01-human-review` before merge.

## Suggested skills

Call the Skill tool for:

- `32.01-create-skeleton` — create the minimal structure and interfaces, with no behavior.
- `32.02-implement-skeleton` — fill in the existing skeleton while preserving its structure and interfaces.
- `22.01-algorithm-design` — validate the check decision, boundaries, and complexity.
- `bash-suite-spec` — update the machine-readable spec and keep policy and tests in sync.
- `41.01-behavior-tdd` — failing behavior test, smallest pass, refactor.
- `33.01-slow-down` — one change at a time; verify and stop.
- `71.01-code-docs` — file header and docblocks.
- `42.01-human-review` — review packet before merge.
- `61.01-ci-spec-gate` — map spec tests to the suite.
- `17.01-contradiction-audit` — resolve the README/config/spec contradictions.
- `21.01-domain-modeling` — only if the team wants `GLOSSARY.md` or an ADR for the shared state protocol.
- `62.01-version-changelog` — when releasing.

## References

- Script: `local/maintenance-reminder.sh`
- Spec: `spec/maintenance-reminder.spec.json`
- Suite schema: `spec/suite.schema.json`
- Tests: `tests/test_reminder.sh`, `tests/test-lib.sh`, `tests/run.sh`
- Reset scripts: `local/arch-maintenance.sh`, `remote/arch-server-maintenance.sh`
- Config: `local/config`, `remote/config`
- Docs: `README.md`, `doc/TEST_PLAN.md` (sections 3.5 and 5)
- Rules: `AGENTS.md`

<!-- AI-generated documentation (not reviewed by a human) -->
## Implementation notes — 2026-11-30

`local/maintenance-reminder.sh` was rewritten. `spec/maintenance-reminder.spec.json` was intentionally not changed, per user instruction. `GLOSSARY.md` and the README correction are still pending.

### Spec update needed before merge

The following behavior differs from or is more specific than the current spec. Update the spec deliberately; do not relax it silently.

1. Unknown options and stray positional arguments now exit 2. The spec's argument list only covers `-c`/`--config-file` and `-h`/`--help`.
2. `DAYS_DUE` is parsed base 10 and accepted only for 0–36500; non-numeric or out-of-range values warn and fall back to 6. The spec currently only says non-numeric falls back.
3. A missing or empty local record is initialized to `now` and reports `NOT DUE`; the spec should describe this explicitly. The remote record gets the same treatment during the single read/bootstrap SSH call.
4. The remote read and first-run bootstrap are one SSH call; a due target uses a second call to create `pending`. Add the call budget if the suite records such constraints.
5. Unknown or failed remote state is reported as `UNKNOWN` (exit 0) and no longer produces a separate "server unavailable" status. Keep the spec's exit-code meaning aligned.
6. `REMOTE_STATUS` was removed; it was dead state. No spec field references it.
7. Notification and log wording is preserved, so the spec's purpose and exit codes remain compatible.

### Docs still needing changes

- `README.md` still says remote checks are disabled by default; the agreed truth is that `SERVER` defaults to `sork.local` in `local/config`. Fix the README, not the config.
- Add `GLOSSARY.md` for record, pending mark, due, not due, unknown, check, reset, target, and access.
- Revisit `doc/TEST_PLAN.md` scenario 14: missing remote state now bootstraps and reports not due instead of unknown.
