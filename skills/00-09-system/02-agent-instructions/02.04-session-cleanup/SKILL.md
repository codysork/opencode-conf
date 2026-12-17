---
name: session-cleanup
description: Deletes the current session's definition file after explicit confirmation.
disable-model-invocation: true
---

<!-- AI-generated documentation (not reviewed by a human) -->
# Session cleanup

Delete the **Session definition** file for the current **Session** when the user
asks to remove it. Definitions are session-scoped and do not record a creator
agent; the current session identifier and matching file header define
ownership. This **Skill** removes only that file after explicit confirmation and
stops when ownership is uncertain.

## Purpose and scope

- **Job:** Remove the current session's canonical session-definition file at
  user request, after confirming the exact target.
- **In scope:** Verify the current session identifier and definition file, ask
  for explicit confirmation, delete that one file, and verify it is gone.
- **Do not use when:** The user wants to create or revise a definition (use
  [session-definition](../02.01-session-definition/SKILL.md)), recover from
  drift (use [the-fuck](../02.02-the-fuck/SKILL.md) or
  [what-in-the-actual-fuck](../02.03-what-in-the-actual-fuck/SKILL.md)), or
  delete another session's file or any other file.

## Invocation

- **Choice:** User-invoked; `disable-model-invocation: true`.
- **Reason:** Deletion is destructive and must be chosen by the user; the
  description is human-facing and costs no model context.
- **Eligibility:** Only a primary **Agent** other than Planner may run it.
  Subagents never invoke it. Planner stops and asks the user to switch.

## Inputs

- **Required:** The user's cleanup request, the current session identifier from
  `OPENCODE_SESSION_ID`, and the existing definition file at
  `/tmp/opencode/session-definition/<session-id>.md`.
- **Optional or defaults:** Not applicable. The identifier must come from
  `OPENCODE_SESSION_ID`; never reuse another session's identifier.

## Outputs

- **Deliverable:** The exact definition path plus a report that the file was
  deleted and verified absent, was already absent, or was not deleted because a
  gate or blocker stopped the Skill.
- **Format and destination:** A concise response in the current session; the
  only file change is removing the confirmed definition file.

## Action limits

- **May do:** Read `OPENCODE_SESSION_ID` and the definition header; check
  whether the exact file exists; delete only that file after approval; verify
  its absence and report.
- **Ask first:** Show the exact path and get explicit user confirmation before
  deletion. If the file's header does not identify the current session, or if
  the user asks to delete another session's file, stop and ask.
- **Must not do:** Delete another session's definition, search or glob for
  definitions, use wildcards, braces, recursive flags, or remove a directory;
  delete or edit any other file; modify the definition instead of deleting it;
  guess the session identifier; delete before confirmation; or act when
  `OPENCODE_SESSION_ID` is unavailable.
- **Enforcement:** `disable-model-invocation: true` makes this user-invoked.
  Deletion uses shell and is gated by the existing `shell` `ask` permission in
  every primary-agent profile; no dedicated delete permission exists, so the
  single-path limit is instruction-level. The Skill changes no permissions.

## Workflow

1. **Check eligibility** — Confirm the active **Agent** is a primary agent
   other than Planner. If Planner, stop and ask the user to switch; if a
   subagent, return to the parent. **Done when:** The active agent is eligible.
2. **Locate the canonical file** — Read `OPENCODE_SESSION_ID` and derive
   `/tmp/opencode/session-definition/<session-id>.md`. If the identifier is
   unavailable, stop and report the blocker; never guess or reuse another
   session's identifier. **Done when:** The exact path is known or a blocker is
   reported.
3. **Verify the target** — Check that the path is a regular file, not a
   directory or symlink, and read its header to confirm it is a session
   definition naming the current session identifier. If the file is absent,
   report `no definition at <path>` and stop with no changes. If the header
   does not identify the current session or cannot be read, stop and report the
   mismatch. **Done when:** The file is confirmed as this session's definition
   or the Skill stops.
4. **Get confirmation** — Show the exact path and state that deleting it
   removes the definition record for this **Session**. Ask for explicit
   confirmation of that path. Wait for the user's confirmation before deletion;
   do not treat the initial request as confirmation. **Done when:** The user
   explicitly confirms the exact path.
5. **Delete only that file** — Remove the confirmed path with a single exact
   file-removal command or tool operation, such as `rm -- <exact-path>` via
   shell after its permission gate. Do not use globs, brace expansion,
   recursive flags, or directory removal. **Done when:** The removal operation
   succeeds or reports a blocker.
6. **Verify and report** — Confirm the exact path no longer exists and report
   the path and result. If deletion failed or the path is still present, stop
   and report the failure without trying another target. **Done when:** Absence
   is verified and reported.

## Gates

- **Eligibility gate:** The active agent must be a primary agent other than
  Planner.
  - **Pass when:** The active agent is eligible.
  - **If it fails:** Stop; Planner asks the user to switch, and a subagent
    returns to its parent.
- **Path gate:** The session identifier must come from `OPENCODE_SESSION_ID`
  and the target must be `/tmp/opencode/session-definition/<session-id>.md`.
  - **Pass when:** The canonical path is derived and is a regular file.
  - **If it fails:** Stop and report the blocker; do not substitute a path.
- **Ownership gate:** The header must identify the file as a session definition
  for the current session, and the file must not be a symlink or directory.
  - **Pass when:** Header and file type match.
  - **If it fails:** Stop and report; do not delete.
- **Confirmation gate:** Explicit user confirmation of the exact path is
  required after the path and consequence are shown.
  - **Pass when:** The user confirms that exact path.
  - **If it fails:** Wait or stop; never delete on the initial request alone.
- **Deletion gate:** Only the confirmed canonical file may be removed.
  - **Pass when:** One non-recursive removal of the exact path succeeds.
  - **If it fails:** Stop and report; never widen the target.
- **Verification gate:** The confirmed path must be absent afterward.
  - **Pass when:** The exact path no longer exists.
  - **If it fails:** Report the failure; do not delete another path.

## Hard stops

- Stop if the active agent is Planner or a subagent, or if
  `OPENCODE_SESSION_ID` is unavailable.
- Stop if the target path is not the canonical definition path, is a directory
  or symlink, is absent, or its header does not identify the current session.
- Stop if the user has not explicitly confirmed the exact path, or asks to
  delete another session's definition or more than this one file.
- Stop if deletion is denied or fails, or if the file still exists after the
  attempt; report what is blocked.

## Completion check

- [ ] The exact canonical definition path was derived from the current session
      identifier, verified as a regular file naming this session, and confirmed
      by the user.
- [ ] Only that file was removed, or the Skill reported that it was already
      absent or that a gate stopped it.
- [ ] Absence is verified and the exact path and result are reported; no other
      file or directory was changed.

## Supporting files

- **Not applicable.** No supporting files are required beside this `SKILL.md`.
