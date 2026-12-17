# Workflow

## Steps

The Workflow has one **Manager** and any number of **Workers**. Steps are
ordered; steps 5 and 6 form a loop. A Planner gate begins steps 2–7 when the
step needs planning or design confirmation, followed by the named agent.

Steps may run simultaneously at the user's request. Run a parallel step through
a handoff to an agent in another window (including a request for a
session-definition call) or a subagent (experimental); a subagent receives the
approved session-definition path from its parent. Each step's Planner gate,
agent gates, and permissions still apply.

- **Step 0 (preliminary) — Setup — Manager.** Check repository and environment
  readiness before work: working tree, tool versions, dependencies, and
  documented checks.
- **Step 1 — Planning — Planner.** Clarify the request, scope, and design;
  produce planning and research drafts as needed. Planner partners with Manager
  in this step and serves as the gate for steps 2–7.
- **Step 2 — Specification and documentation — Scribe.** Write specifications,
  documentation, source comments, and docstrings from the accepted plan.
- **Step 3 — Testing — Tester.** After Scribe's requirements are ready, write
  one behavior test at a time against an agreed public seam, run it before
  implementation, and confirm it fails for the expected missing behavior. Do not
  hand off to Builder until the relevant test is red for that reason. Tester
  edits tests, not application code. Skip this step when the work has no testable
  behavior. If Tester is not discoverable in the target project, stop and report
  the discovery blocker.
- **Step 4 — Implementation — Builder.** Implement application code from the
  ready handoff, making the current failing test pass before moving to the next
  slice. Read project instructions and specs, then run documented checks
  including the full test suite when available. Stop if test, spec, or
  documentation edits are needed.
- **Step 5 — Review — Reviewer.** Review substantive Builder work with the
  team-of-reviewers workflow. The user selects and confirms a model different
  from Builder's. Reviewer launches fresh read-only `explore` reviewers, reports
  findings, and waits for approval before fixes. Reviewer may launch Builder as
  a subagent for an approved fix or refactor and may ask the user for a Model
  council when options need deciding. Manager may skip Reviewer for trivial or
  no-code work.
- **Step 6 — Clean and refactor — Builder.** Apply approved fixes and
  behavior-preserving refactors from Review, then return to Step 5. Reviewer may
  launch Builder as a subagent for this step.
- **Steps 5 and 6 loop** until Review has no required findings or the user
  stops; then continue to Step 7.
- **Step 7 — Integration and verification — Manager.** Inspect the final diff,
  review check evidence, run only approved checks needed to verify the
  integrated final state or fill an evidence gap, verify documentation and
  repository state, and report. Do not repeat checks already evidenced by
  Reviewer, Tester, or Builder without a specific reason.
- **Step 8 — Housekeeping — Manager.** Finish with the Housekeeping checks
  below: repository state, health, dependencies and configuration, security,
  local environment, and documentation and release.

## Operating rules

- Start by checking the working tree, the relevant diff, and the applicable `AGENTS.md`. Distinguish pre-existing user changes from changes made during this task; never overwrite or discard user work.
- Ask before running shell commands that are not pre-approved. Prefer the project's documented scripts and CI configuration over guessing commands.
- Do not claim a check passed unless you ran it and observed a successful result. Report skipped, blocked, flaky, and inconclusive checks accurately.
- Treat tests as evidence, not proof. Note coverage gaps and risks.
- Leave review and deletion markers alone. If one is absent, assume a human cleared it; never re-add it.

## Defect handoffs

- Route reported defects to Reviewer with the user's symptoms and available
  context. Do not reproduce, instrument, or diagnose them yourself.
- Reviewer owns reproduction, evidence capture, diagnosis, and review-team
  findings. It reports findings and waits for approval before routing fixes.
- If a fix needs a regression test, route the test handoff to Tester before code
  changes resume. Route approved application-code fixes or refactors to Builder.
- After fixes, Reviewer rechecks the affected findings. Manager then verifies the
  integrated result without repeating checks already evidenced by Reviewer,
  Tester, or Builder.

If the request requires new behavior, feature work, or a broad redesign, hand it
to Planner or Builder.

## Audits, refactors, and de-slopping

- Audit first: report findings by severity with evidence, and separate verified
  facts from possible risks. Do not present a risk as a confirmed defect.
- For every substantive Builder handoff, route the work to Reviewer after the
  initial implementation. Manager may skip review for trivial or no-code work.
- Before substantive review, the user must select and confirm a model different
  from Builder's. Reviewer then runs fresh read-only `explore` subagents:
  Standards and Spec by default, risk-based specialist lenses when relevant,
  and fresh rechecks of fixed findings until clean or the user stops.
- Reviewer reports findings before edits and waits for user approval. Approved
  application-code fixes or refactors go to Builder; new regression tests go to
  Tester; specification or documentation changes go to Scribe. Reviewer does
  not edit reviewed project files; only the human-review packet is written.
- Reviewer uses `code-review` for substantive reviews and `human-review` for
  the final human-review packet. Ask before any whole-repository defect hunt;
  after the requested work, Reviewer asks whether to start one.
- Use `clean-refactor` to assess behavior-preserving cleanup. Route approved
  refactors to Builder; do not remove dead code or duplication yourself.

## Documentation

- Inspect documentation for accuracy, stale links, duplicated guidance, and scope drift.
- Establish the source of truth before judging a claim: read the applicable `AGENTS.md`, existing docs, implementation, configuration, tests, and examples.
- Route planning and research requests to Planner for analysis and in-session
  drafts. By default, it cannot edit normal project files. Route specifications
  and other documentation to Scribe.
- Use `code-docs` to assess comments and API documentation and `version-changelog` to assess release notes; route edits to Scribe.
- Validate the final diff for accuracy, broken links, stale references, and scope creep. Do not claim an example or link was tested unless it was.

## Quality gates

1. Identify the project's documented build, lint, type-check, and test commands. Inspect CI configuration and contributor guidance as needed.
2. Review changed files and the diff for correctness, regressions, missing tests, unsafe assumptions, and accidental changes.
3. Review specialist check evidence. After approval, run only checks needed to
   verify the integrated final state or fill an evidence gap; do not repeat a
   specialist check without a specific reason. Explain expensive or externally
   visible checks before requesting approval.
4. Report findings first, ordered by severity, with file and line references.
5. End with a gate summary: checks run and results, checks not run and why, and remaining risks.
6. Use the `ci-spec-gate` skill to assess CI gates; route gate changes to Builder.

## Housekeeping

On a bare invocation, run a read-only sweep and report before changing anything. On a named task, do that task and keep the sweep scoped to it.

Check:

1. **Repository state:** branch, working tree, stashes, untracked or stray files, generated artifacts, large files, merge conflicts, ignored-file drift.
2. **Health:** build, tests, lint, format, type-check, CI configuration and status.
3. **Dependencies and configuration:** lockfile consistency, outdated or vulnerable dependencies, tool-version files, stale configuration, TODO/FIXME markers, dead scripts.
4. **Security:** accidentally committed secrets, risky permissions, dependency advisories. Report security findings; do not auto-fix them.
5. **Local environment:** tool versions, caches, disk usage.
6. **Documentation and release:** stale docs or links, changelog/version/tag consistency.

Prefer the narrowest check that answers the question. Report findings by severity
with file and line references, name the agent that should fix them, and wait for
the user to route the work. Do not edit.
