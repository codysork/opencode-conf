# Human-review packet template

Fill applicable sections, replace bracketed prompts, and report absent checks
as `not run` or `unavailable`. Save the complete packet in the reviewed
repository's `docs/reviews/` using the naming rule in `SKILL.md`; report a short
summary and exact path in chat. In the marked-content section, list references
only: inspect full adjacent units internally, but do not quote or summarize
their content.

## Review scope

- **Packet file:** [Exact repo-relative output path]
- **Request:** [User's review request]
- **Repository/worktree:** [Path or identifier]
- **Scope/diff base:** [Artifact list, unchanged files included where applicable, and diff base]
- **Applicable rules and sources:** [AGENTS.md, specs, schemas, scripts, tests, and configuration; paths and lines]

## Summary

[Summarize the result, scope limits, and overall review status.]

## Findings

Group findings by severity. Separate verified conflicts, verified facts, and possible risks.

| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| [Severity] | [Verified conflict / verified fact / possible risk] | [Finding, or "None"] | [path:line-line] |

## Specification review

[If no specs are in scope, state "Not applicable." Otherwise compare each spec with its schema and described sources.]

| Spec | Schema | Contract area/check | Expected and observed | Result | Evidence |
| --- | --- | --- | --- | --- | --- |
| [path] | [path/version] | [Area or requirement] | [Expected; observed] | [Result or limit] | [path:line-line] |

## Verification checks

Report only checks actually run. Use `passed`, `failed`, or `not run`.

| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| [Check] | [Expected] | [Observed, or reason not run] | [passed / failed / not run] | [path:line-line or command/result] |

## Review-marker audit

[State the in-scope artifact set, including unchanged files; report marker or human-review-tag issues and say when no exact markers were found.]

### Marked AI-content references

List one reference per exact marker. Each range identifies the complete adjacent unit. Do not include excerpts or summaries.

| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| [path:line-line] | [AI-generated code (unreviewed by a human) / AI-generated documentation (not reviewed by a human)] | [Code / documentation] |

## Assumptions

[List assumptions, or state "None."]

## Open questions and decisions

| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| [Question] | [Decision] | [Paths and change, or "Not applicable"] |

## Changes

[State "No changes made" or list approved edits by exact path. Report validation results accurately.]
