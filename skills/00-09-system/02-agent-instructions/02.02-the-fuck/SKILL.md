---
name: the-fuck
description: User-invoked light reset for an agent's initial or isolated drift.
disable-model-invocation: true
---

# The-fuck

This is a light reset for an initial or isolated drift. It does not start a
stronger recovery; if failure continues after correction or a clear repeated
pattern emerges, the user may separately invoke
[what-in-the-actual-fuck](../02.03-what-in-the-actual-fuck/SKILL.md).

<!-- AI-generated documentation (not reviewed by a human) -->
## Purpose and scope

- **Job:** Restore task alignment after one initial or isolated drift,
  task misread, or missed requirement.
- **In scope:** Re-read the latest request, applicable instructions, and the
  approved **Session definition**; identify the specific miss or blocking
  ambiguity; make a correction within the original authorization; and verify
  it.
- **Do not use when:** Failure continues after a clear correction or a repeated
  pattern is evident; the user may choose the stronger recovery instead.

## Invocation

- **Choice:** User-invoked; `disable-model-invocation: true`.
- **Reason:** The user chooses when to run a light reset. Neither the model nor
  another Skill starts it.

<!-- AI-generated documentation (not reviewed by a human) -->
## Inputs

- **Required:** The latest user request, the approved session definition,
  applicable project instructions, and current task or work state. If no
  approved session definition exists, load
  [session-definition](../02.01-session-definition/SKILL.md) and obtain user
  approval before continuing; Planner stops and asks the user to switch.
- **Optional or defaults:** Relevant earlier session turns when needed to
  identify the miss; otherwise, not applicable.

## Outputs

- **Deliverable:** A corrected task result and its verification status, or one
  focused question and a clear blocker.
- **Format and destination:** The current session and authorized work area; no
  separate artifact.

<!-- AI-generated documentation (not reviewed by a human) -->
## Action limits

- **May do:** Re-read the request, instructions, and approved session
  definition; correct the specific miss within the original authorization; and
  verify the result.
- **Ask first:** If the correction would exceed the original authorization, or
  if the session definition is missing or unclear.
- **Must not do:** Defend or repeat the failed approach, invent requirements,
  claim work not done, override higher-priority instructions, let earlier agent
  statements override the session definition or active agent profile, or start
  a stronger recovery automatically.
- **Enforcement:** `disable-model-invocation: true` makes this user-invoked.
  Other action limits are instructions; this Skill adds no tool permissions.

<!-- AI-generated documentation (not reviewed by a human) -->
## Workflow

1. **Re-read** — Assume prior context may be stale; stop and read the latest
   user request, applicable instructions, and approved session definition.
   Apply the role rule: the active agent profile is the only source of current
   role identity; earlier assistant turns are historical work. **Done when:**
   The active request, constraints, role, and authoritative expectation are
   clear.
2. **Find the miss** — Identify the specific requirement missed or the exact
   ambiguity blocking progress. **Done when:** The miss is grounded in the
   request, instructions, or session definition; if none is found, do not
   invent one.
3. **Correct** — Make the smallest correction within the original
   authorization. If genuinely blocked, ask one focused question instead.
   **Done when:** The correction is complete or the question is asked.
4. **Verify and stop** — Check the result against the request, instructions,
   and session definition and report any blocker. If failure continues, stop
   and leave the choice of stronger recovery to the user. **Done when:** The
   result and any remaining blocker are reported accurately.

<!-- AI-generated documentation (not reviewed by a human) -->
## Gates

- **Evidence gate:** The missed requirement must be grounded in the active
  request, instructions, or approved session definition.
  - **Pass when:** A specific miss or blocking ambiguity is identified.
  - **If it fails:** Do not invent a miss; ask one focused question only if the
    user can resolve the uncertainty.
- **Authorization gate:** The correction must fit the original task
  authorization.
  - **Pass when:** No broader scope or permission is needed.
  - **If it fails:** Stop and ask for approval before continuing.

<!-- AI-generated documentation (not reviewed by a human) -->
## Hard stops

- Stop if no approved session definition exists, instructions conflict, the
  blocking ambiguity remains unresolved, or the correction would exceed the
  original authorization.
- Stop after the light correction if the failure continues; report it and let
  the user choose whether to invoke a stronger recovery.

<!-- AI-generated documentation (not reviewed by a human) -->
## Completion check

- [ ] Report either the corrected result and verification against the request
      and session definition or the blocker.
- [ ] Do not automatically start another recovery.

## Supporting files

- **Not applicable.** No supporting files are required beside this `SKILL.md`.
