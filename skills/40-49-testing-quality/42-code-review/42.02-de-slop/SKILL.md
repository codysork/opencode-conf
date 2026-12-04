---
name: de-slop
description: Finds and fixes low-value AI-generated code — speculative abstractions, duplication, reinvention, dead code, defensive noise, misleading comments, and invented APIs — then verifies the cleanup. Use when asked to de-slop code, clean up AI-generated code, or review a diff for AI slop.
---

<!-- AI-generated documentation (not reviewed by a human) -->
# De-slop

Remove content that exists because the generator could produce it, not because
the problem needs it. Report evidence first; fix only what the user approves.

## What counts as slop

Slop adds maintenance or comprehension cost without earning its place. It is
not an ordinary bug, a deliberate simplification, a local style choice, or a
real TODO.

1. **Dead or speculative code** — unused or unreachable code, future-proofing,
   placeholder TODOs, commented-out code.
2. **Needless surface** — unused imports, dependencies, options, or config;
   invented APIs or options that do not exist.
3. **Duplication** — near-identical blocks and copy-paste variants.
4. **Reinvention** — a helper, script, or utility that the standard library, an
   installed dependency, or an existing project utility already provides.
5. **Defensive noise** — guards for impossible cases, broad catches, silent
   fallbacks that hide failure.
6. **Explanation noise** — comments or docs that restate the code or overclaim
   what it does.
7. **False confidence** — tests that assert nothing, mocks that test themselves,
   docs or comments claiming behavior that was never verified.

Before accepting a custom helper, script, or utility, check the standard
library, installed dependencies, and existing project utilities. Prefer the
existing capability. Do not add a dependency just to remove reinvention; report
that decision instead.

## Workflow

1. **Scope.** Review the paths, diff, or commit range the user names. Include
   code, tests, comments, and docs in that scope. Treat markers or agent
   authorship as context only; never infer "AI-generated" from style. If no
   scope is named, use the current uncommitted diff and confirm it.
2. **Read context.** Inspect callers, tests, configuration, entry points, and
   nearby examples of local convention. Make no edits yet.
3. **Audit.** Find slop and record each finding: location, family, evidence,
   impact, fix class, confidence. Order by impact. Use `verified` only when the
   reference or behavior check was actually performed; otherwise use
   `suspected`.
4. **Approve.** Present the table. Ask for one approval of the verified safe set
   and per-item approval for behavior changes. Do not edit before approval.
5. **Fix in units.** One contiguous change at a time. Use `edit`, not `write`, on
   existing files. Stop if a fix needs an unlisted file or changes behavior.
6. **Verify.** Run the narrowest check that can falsify the unit: existing test,
   lint, typecheck, build, or targeted smoke check. Capture the baseline before
   editing. If no check exists, say so. If the baseline is red, report it and do
   not fix unrelated failures.
7. **Report.** State what changed, what remains, and what was not verified.
   Re-read the final diff for new slop. Note that review markers still need a
   human.

## Fix classes

- **Delete** — remove content that is provably unused, with no dynamic
  references.
- **Simplify** — rewrite without changing behavior.
- **Correct** — change behavior or contract; requires per-item approval.
- **Report only** — risky or ambiguous; make no edit.

A **safe cleanup** is a verified delete or simplify. A **behavior change** is a
correct.

## Guardrails

- Never edit vendored, generated, or lock files unless the user explicitly names
  them and approves the risk.
- Never remove code without checking static and dynamic references, including
  entry points, reflection, templates, and configuration.
- Never change public interfaces, data formats, error behavior, or side effects
  without explicit approval.
- Never add abstractions, dependencies, tests, or docs to fix slop.
- Never commit.
- Never "fix it while I'm here" or expand beyond the approved list.
- Leave review markers alone. If one is absent, assume a human cleared it;
  never re-add it.
- For an empty test, delete it only if the behavior is covered elsewhere;
  otherwise report the gap and ask. Do not invent a replacement test.
- Do not produce a numeric slop score or a report file unless asked.
- Use the active agent's tools and approval rules. Ask before shell commands;
  use shell only for verification and `git diff`.

## Deletion markers

When a fix deletes a function, method, class, module-level block, documentation
section, or file, follow the governing deletion-marker rule. In this config,
code uses `Code deleted by AI (unreviewed by a human)` and documentation uses
`Documentation deleted by AI (unreviewed by a human)`.

- Partial deletion: one marker at the same indentation as the first line of the
  deleted block, one per contiguous region.
- Whole-file deletion or a file type with no comment syntax: record the path in
  the report.
- Do not mark line-level edits, unused imports, formatting, renames or moves,
  equivalent replacements, or commented-out code.
- Leave deletion markers alone. If one is absent, assume a human cleared it;
  never re-add it.

## Not for

- Marker and spec packets: `42.01-human-review`.
- Large structural refactors: `31.01-clean-refactor` or `33.01-slow-down`.
- Ordinary bugs: report them separately; do not fix them as slop.
