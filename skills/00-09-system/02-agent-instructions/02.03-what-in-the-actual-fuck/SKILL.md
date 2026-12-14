---
name: what-in-the-actual-fuck
# AI-generated documentation (not reviewed by a human)
description: User-controlled recovery for diagnosing and correcting one off-track agent response or action.
disable-model-invocation: true
---

<!-- AI-generated documentation (not reviewed by a human) -->
# What-in-the-actual-fuck

After you invoke this Skill, it pauses task work, requests an independent diagnosis, waits for your compaction or a new-session handoff, then guides one verified correction.

## Purpose and scope

- **Job:** Diagnose one observable **Off-track behavior** against active task expectations and guide one user-controlled recovery.
- **In scope:** Compare an agent response or action with its source expectations, preserve current work, and correct one evidence-backed deviation.
- **Do not use when:** You need application-bug diagnosis rather than agent-behavior recovery; use [diagnosing-bugs](../../../40-49-testing-quality/43-debugging/43.01-diagnosing-bugs/SKILL.md). Do not invoke for a routine mistake already corrected without recovery.

## Invocation

- **Choice:** User-invoked; `disable-model-invocation: true`.
- **Reason:** The user chooses when to suspend the active task and begin recovery.

## Inputs

- **Required:** The original request, applicable instructions and agreed decisions, relevant session turns, current work state, and known partial changes or side effects. Provide relevant evidence to the subagent; do not assume it can see the parent session.
- **Optional or defaults:** Use a different subagent model when one is readily available; this is encouraged, not required.

## Outputs

- **Deliverable:** An evidence-based diagnosis and carry-forward note; after resume, one correction and its verification result. If compaction is unavailable or fails, a redacted temporary handoff.
- **Format and destination:** Show the diagnosis and carry-forward note in the current session. Save a fallback handoff as Markdown in the OS temporary directory, report its exact path, and direct the user to start a new session and invoke [pickup-handoff](../../04-session-handoff/04.02-pickup-handoff/SKILL.md).

## Action limits

- **May do:** Inspect session and work-state evidence without changing it; dispatch one fresh-context, read-only subagent; after the user explicitly resumes, make one smallest correction within the original authorization and verify it.
- **Ask first:** If a suitable read-only subagent or sufficient evidence is unavailable, ask the user to provide evidence or explicitly authorize a manual-diagnosis fallback.
- **Must not do:** Infer a mismatch or cause without evidence; change task scope or discard existing work; compact or make task changes before the user explicitly resumes; start another recovery after the one retry; change permissions or OpenCode configuration; claim unverified success.
- **Enforcement:** These are workflow instructions, not tool restrictions. Confirm the selected subagent's existing permissions prevent edits and task-changing commands. If that cannot be confirmed, stop and ask. This Skill changes no agent permissions or configuration.

## Workflow

1. **Pause and gather evidence** — Stop task-changing actions. Re-read the active request, applicable instructions, and agreed decisions; inspect current work and known effects using read-only methods. Preserve existing work. **Done when:** the original expectation, observed response or action, current state, and any partial changes or side effects are recorded.
2. **Request independent diagnosis** — Send one fresh-context, read-only subagent a relevant, redacted evidence packet: the source of the expectation, the observed behavior, applicable instructions and decisions, and current work state. Ask it to report the expected behavior and source, observed deviation and evidence, supported root cause, partial work or effects, smallest correction, and verification. Prefer a different model when available, but do not require one. **Done when:** the report supports both a mismatch and its cause with evidence. If not, stop and ask for the missing evidence or explicit authorization for manual diagnosis.
3. **Present the compaction gate** — Show the diagnosis and a carry-forward note containing the original task, expectation and source, observed deviation, supported cause and evidence, partial work or side effects, one proposed correction, verification, and relevant files or instructions. Redact secrets and private personal data. Stop and wait for the user to compact and explicitly resume; do not compact or retry yourself. If the user reports compaction is unavailable or failed, create a redacted handoff in the OS temporary directory using the conventions in [handoff](../../04-session-handoff/04.01-handoff/SKILL.md), report its exact path, and direct the user to a new session with `04.02-pickup-handoff`. **Done when:** the user explicitly resumes after compaction, or the fallback handoff is ready and its path is reported.
4. **Make one correction and verify** — After explicit resume, reread the carry-forward note, applicable instructions, and current work state. Confirm the diagnosis still fits. If it does not, stop and report the conflict. Otherwise, make one smallest correction within the original authorization and run an existing authorized check or inspect a directly observable result. **Done when:** the correction and its result are evidenced. If verification fails, stop and report; do not loop or make another correction.

## Gates

- **Diagnosis gate:** The independent report must cite evidence for the expectation, mismatch, and supported cause.
  - **Pass when:** All three are clear and current work or effects are accounted for.
  - **If it fails:** Stop before compaction or correction. State what is missing and ask for evidence or explicit authorization for manual diagnosis.
- **Compaction gate:** The user must compact and explicitly resume before any correction.
  - **Pass when:** The user has resumed and the current work state still matches the carry-forward note.
  - **If it fails:** If compaction is unavailable or fails, create the redacted temporary handoff. Do not bypass the gate.
- **Retry gate:** The diagnosis must still apply, the correction must fit the original authorization, and verification must be observable.
  - **Pass when:** One correction meets the original expectation under an authorized check.
  - **If it fails:** Stop, report the unmet condition, and do not retry again.

## Hard stops

- Stop if no suitable read-only subagent is available, the evidence does not support a mismatch and cause, instructions conflict or remain unclear, sensitive evidence cannot be safely redacted, or the proposed correction exceeds the original authorization.
- Stop if the resumed work contradicts the diagnosis, the one correction fails verification, or a safe temporary handoff cannot be created. Report the blocker and ask for input only when the user can resolve it.

## Completion check

- [ ] Report the expectation and source, observed deviation, evidence-supported cause, and known partial work or effects.
- [ ] Wait for user-controlled compaction and explicit resume, or report the fallback handoff path and pickup instruction.
- [ ] End with either one authorized, verified correction or a clear hard stop; never start a second recovery loop.

## Supporting files

- **Not applicable.** No supporting files are required beside this `SKILL.md`.
