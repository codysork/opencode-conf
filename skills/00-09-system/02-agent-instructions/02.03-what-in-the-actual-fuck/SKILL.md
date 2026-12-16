---
name: what-in-the-actual-fuck
description: User-controlled recovery for persistent agent drift.
disable-model-invocation: true
---

# What-in-the-actual-fuck

After you invoke this Skill for continued failure, it pauses task work,
requests an independent diagnosis, waits for your compaction or a new-session
handoff, then guides one verified correction.

## Purpose and scope

- **Job:** Diagnose continued or repeated **Off-track behavior** and guide one
  user-controlled recovery when the agent fails to regain task trajectory
  after a clear correction or a repeated pattern is evident.
- **In scope:** Compare relevant agent responses or actions with active task
  expectations, preserve current work, and correct one evidence-backed
  deviation. The exact same mistake need not recur if the agent continues to
  go off track after correction.
- **Do not use when:** The issue is an isolated drift that needs only a light
  reset; the user may choose [the-fuck](../02.02-the-fuck/SKILL.md). Do not
  use for a routine mistake already corrected, or for application-bug
  diagnosis; use
  [diagnosing-bugs](../../../40-49-testing-quality/43-debugging/43.01-diagnosing-bugs/SKILL.md)
  for the latter.

## Invocation

- **Choice:** User-invoked; `disable-model-invocation: true`.
- **Reason:** The user chooses when to suspend the active task and begin recovery.

## Inputs

- **Required:** The original request, the approved session definition at
  `/tmp/opencode/session-definition/<session-id>.md`, **Agent instructions**,
  verbatim relevant user turns, current work state, and known partial changes
  or side effects. The Agent supplies only the definition path, paths to the
  active **Agent** profile and loaded **Skill** files, work-state/diff
  locations, and verbatim user messages to the subagent; it labels its own
  claims unverified and does not author the evidence packet, summarize
  instructions, or provide a diagnosis. Do not assume the subagent can see the
  parent session. If no approved session definition exists, stop and ask the
  user to create one with
  [session-definition](../02.01-session-definition/SKILL.md).
- **Optional or defaults:** Use a different subagent model when one is readily
  available; this is encouraged, not required.

## Evidence standard

- **Sufficient evidence:** The supplied material is sufficient for independent
  diagnosis when a fresh, read-only subagent can read the session definition,
  the calling agent's **Agent instructions**, and repository/work state
  directly, verify the active expectation and its source, the observed
  behavior, either further **Off-track behavior** after a clear correction or
  at least two distinct, related instances showing a repeated pattern, and the
  current work state and known effects. The instances need not repeat the
  exact same mistake. This supports diagnosis, not an assumed cause; any
  reported cause must also be supported by evidence.
- **Provide evidence:** The Agent passes the subagent the session-definition
  path, active agent profile and loaded skill file paths, current work-state
  and diff locations, and relevant user messages verbatim, including the
  original request and the clear correction. The subagent reads the
  definition, calling agent's **Agent instructions**, and repository state
  itself. The Agent labels any of its own claims unverified and does not
  include its own diagnosis, conclusion, or instruction summary. Separate
  observations from inferences, with file and line references where
  available. If a needed source is inaccessible, report the blocker; do not
  ask the user to provide evidence.

## Outputs

- **Deliverable:** An evidence-based diagnosis and carry-forward note; after
  resume, one correction and its verification result. If compaction is
  unavailable or fails, a redacted temporary handoff.
- **Format and destination:** Show the diagnosis and carry-forward note in
  the current session. Save a fallback handoff as Markdown in the OS temporary
  directory, report its exact path, and direct the user to start a new session
  and invoke [pickup-handoff](../../04-session-handoff/04.02-pickup-handoff/SKILL.md).

## Action limits

- **May do:** Inspect session and work-state evidence without changing it;
  dispatch one fresh-context, read-only subagent with the definition path,
  active agent profile and loaded skill file paths, work-state/diff locations,
  and verbatim user messages; after the user explicitly resumes, make one
  smallest correction within the original authorization and verify it.
- **Ask first:** If no approved session definition exists, report it and ask
  the user to create one. If a suitable read-only subagent or sufficient
  evidence is unavailable, report the limitation. Ask only for explicit
  authorization before a manual-diagnosis fallback.
- **Must not do:** Author the evidence packet, summarize the calling agent's
  instructions, or supply the Agent's own diagnosis or conclusion to the
  subagent; infer a mismatch or cause without evidence; change task scope or
  discard existing work; compact or make task changes before the user
  explicitly resumes; start another recovery after the one retry; change
  permissions or OpenCode configuration; claim unverified success.
- **Enforcement:** These are workflow instructions, not tool restrictions.
  Confirm the selected subagent's existing permissions prevent edits and
  task-changing commands. If that cannot be confirmed, stop and ask. This Skill
  changes no agent permissions or configuration.

## Workflow

1. **Pause and gather inputs** — Stop task-changing actions. Re-read the
   active request, approved session definition, **Agent instructions**, and
   current work with read-only methods; preserve existing work. Record either
   a clear correction followed by failure to regain task trajectory, or a
   clear repeated pattern; the exact same mistake need not recur. Do not
   author an evidence packet or diagnosis. **Done when:** The definition path,
   active agent profile and loaded skill file paths, relevant user messages
   verbatim (including original request and correction), work-state/diff
   locations, current state, and any partial changes or side effects are
   recorded; if no definition exists, stop.
2. **Request independent diagnosis** — Send one fresh-context, read-only
   subagent the definition path, active agent profile and loaded skill file
   paths, work-state/diff locations, and verbatim user messages, and ask it to
   read the definition, calling agent's **Agent instructions**, and repository
   state directly. Do not include the Agent's own diagnosis, conclusion, or
   instruction summary; label any Agent claim unverified. Ask it to report the
   expected behavior and source, observed continued failure and evidence,
   supported root cause, partial work or effects, smallest correction, and
   verification. Prefer a different model when available, but do not require
   one. **Done when:** The report supports continued mismatch and its cause
   with evidence. If no suitable subagent or sufficient evidence is available,
   or the report does not support the mismatch and cause, stop and state what
   is unsupported. Ask only for explicit authorization before manual diagnosis.
   After authorization, analyze accessible evidence and label the result as
   non-independent. If it still does not support the mismatch and cause, stop;
   do not ask the user to provide evidence.
3. **Present the compaction gate** — Show the diagnosis and a carry-forward
   note containing the original task, expectation and source including the
   session definition path, observed continued pattern and relevant
   deviations, supported cause and evidence, partial work or side effects, one
   proposed correction, verification, and relevant files or instructions.
   Redact secrets and private personal data. Stop and wait for the user to
   compact and explicitly resume; do not compact or retry yourself. If the
   user reports compaction is unavailable or failed, create a redacted handoff
   in the OS temporary directory using the conventions in
   [handoff](../../04-session-handoff/04.01-handoff/SKILL.md), report its exact
   path, and direct the user to a new session with `04.02-pickup-handoff`.
   **Done when:** The user explicitly resumes after compaction, or the fallback
   handoff is ready and its path is reported.
4. **Make one correction and verify** — After explicit resume, reread the
   carry-forward note, approved session definition, applicable instructions,
   and current work state. Confirm the diagnosis still fits the session
   definition. If it does not, stop and report the conflict. Otherwise, make
   one smallest correction within the original authorization and run an
   existing authorized check or inspect a directly observable result. **Done
   when:** The correction and its result are evidenced. If verification fails,
   stop and report; do not loop or make another correction.

## Gates

- **Continued-failure gate:** Evidence must show failure to regain task
  trajectory after a clear correction or a clear repeated pattern; one
  isolated event is insufficient.
  - **Pass when:** The subagent directly verifies the correction and
    subsequent behavior or enough related behavior to establish a repeated
    pattern.
  - **If it fails:** Stop before diagnosis or correction. Explain that the
    evidence shows only an isolated event; the user may choose the-fuck for a
    light reset.
- **Diagnosis gate:** The independent report, or a manual diagnosis explicitly
  authorized by the user, must cite evidence from the session definition, the
  calling agent's **Agent instructions**, or another source for the
  expectation, continued mismatch, and supported cause.
  - **Pass when:** All three are clear and current work or effects are accounted for.
  - **If it fails:** Stop before compaction or correction. State which claim
    remains unsupported. If manual diagnosis has not been authorized, ask only
    for explicit authorization for that fallback. If authorized manual
    diagnosis still fails, stop without asking the user to provide evidence.
- **Compaction gate:** The user must compact and explicitly resume before any correction.
  - **Pass when:** The user has resumed and the current work state still matches the carry-forward note.
  - **If it fails:** If compaction is unavailable or fails, create the redacted temporary handoff. Do not bypass the gate.
- **Retry gate:** The diagnosis must still apply, the correction must fit the original authorization, and verification must be observable.
  - **Pass when:** One correction meets the original expectation under an authorized check.
  - **If it fails:** Stop, report the unmet condition, and do not retry again.

## Hard stops

- Stop if no approved session definition exists; ask the user to create one
  with session-definition. Also stop if independent diagnosis is unavailable
  or inconclusive and manual diagnosis has not been authorized, or an
  authorized manual diagnosis still cannot support the mismatch and cause;
  instructions conflict or remain unclear; sensitive evidence cannot be
  safely redacted; or the proposed correction exceeds the original
  authorization. Report what cannot be confirmed; do not ask the user to
  provide evidence.
- Stop if the resumed work contradicts the diagnosis, the one correction fails
  verification, or a safe temporary handoff cannot be created. Report the
  blocker and ask for input only when the user must make a decision; do not ask
  the user to provide evidence.

## Completion check

- [ ] Report the expectation and source including the session definition path
      and calling agent instruction sources, evidence of continued or repeated
      failure, evidence-supported cause, and known partial work or effects.
- [ ] Wait for user-controlled compaction and explicit resume, or report the fallback handoff path and pickup instruction.
- [ ] End with either one authorized, verified correction or a clear hard stop; never start a second recovery loop.

## Supporting files

- **Not applicable.** No supporting files are required beside this `SKILL.md`.
