---
name: session-definition
description: >-
  Defines and revises the user-approved session definition for a Session. Use
  at the start of a session for agents whose mode is primary or all except
  Planner, or when the user asks to revise the definition.
---

# Session definition

Create one user-approved definition for the current **Session** and keep it as
the authoritative expectation for later agents and recovery checks. The
definition is a temporary session file, not a repository document.

## Purpose and scope

- **Job:** Establish one user-approved **Session definition** when an eligible
  agent requests a call at the start of a **Session**, or revise it only with
  explicit user approval.
- **In scope:** Ask for missing definition fields, draft the definition, get
  explicit user approval, write or update the canonical file, and verify it.
- **Do not use when:** The user wants application-bug diagnosis, drift recovery
  (use [the-fuck](../02.02-the-fuck/SKILL.md) or
  [what-in-the-actual-fuck](../02.03-what-in-the-actual-fuck/SKILL.md)), or a
  standalone specification. Planner and subagents never invoke this Skill.

## Invocation

- **Choice:** Model-invoked.
- **Reason:** At the start of every session, every agent whose mode is
  `primary` or `all` except Planner asks the user to start a
  `session-definition` call, and any eligible agent may load it when the
  definition is missing or the user asks to revise it. The user can also invoke
  it directly.
- **Planner exception:** Planner neither invokes nor needs this Skill; it
  partners with Manager or gates other agents and uses the active definition as
  context. If Planner is asked to run it, stop and ask the user to switch to an
  eligible agent.

## Inputs

- **Required:** The latest user request, applicable project instructions, the
  current harness session identifier (`OPENCODE_SESSION_ID`), and current work
  state. For a handoff resume, also the handoff path and its definition; for a
  revision, the current approved definition and the requested change.
- **Optional or defaults:** Relevant specifications, glossaries, and ADRs as
  context pointers only; never copy their text into the definition.

## Outputs

- **Deliverable:** A user-approved session definition file and a concise report
  of its path and revision, or the missing inputs or blocker.
- **Format and destination:** Markdown at
  `/tmp/opencode/session-definition/<session-id>.md`. Show the complete draft
  in the current session before approval; report the exact path after writing.

## Action limits

- **May do:** Read applicable instructions, specifications, and current work
  state; ask focused questions; draft the definition; after explicit approval,
  write or update only the canonical file using the write/edit tool; read it
  back and report.
- **Ask first:** Explicit approval of the exact text before every create or
  revision; explicit user confirmation before adopting a handed-off
  definition. If the session identifier is unavailable, the target path is
  unwritable, or permissions block the write, stop and report the blocker.
- **Must not do:** Invoke or write as Planner; act as a subagent; edit project
  files; use shell to write the definition; invent missing scope, success
  criteria, or stop conditions; include secrets or private personal data;
  overwrite an existing definition without an approved revision; or proceed
  without explicit approval.
- **Enforcement:** This Skill is model-invoked. OpenCode permissions give every
  eligible agent (mode `primary` or `all`, except Planner) an ordered `edit`
  `ask` rule for `/tmp/opencode/session-definition/**`; the tool permission
  prompt is an additional gate, not a substitute for explicit user approval.
  Read-only after approval is instruction-level plus that prompt, not an
  OS-level lock. The Skill changes no permissions itself.

## Workflow

1. **Check eligibility** — Confirm the active agent's mode is `primary` or
   `all` and it is not Planner. Planner stops and asks the user to switch to an
   eligible agent; a subagent returns to its parent without creating or editing
   a definition. **Done when:** The active agent is eligible.
2. **Locate the canonical path** — Read the current session identifier and
   derive `/tmp/opencode/session-definition/<session-id>.md`. Never guess the
   identifier or reuse another session's file. **Done when:** The exact path
   is known or a blocker is reported.
3. **Check for an existing definition** — Read the file if present. Without a
   user revision request, do not overwrite it; use it as approved. On a
   handoff resume, verify the handed-off definition file exists and matches,
   ask the user to confirm it, and use it without rewriting; if absent, create
   one with approval. **Done when:** No definition exists, an existing
   definition is confirmed, or a revision is explicitly requested.
4. **Gather definition content** — Re-read the latest user request and
   applicable instructions. Ask only for missing goal, scope, success criteria,
   stop conditions, or constraints; ground each field in the user's request or
   an instruction source, and record context pointers instead of copying specs.
   **Done when:** Every field is grounded or a focused question is pending.
5. **Draft** — Build the complete definition with the fixed sections below,
   including the role rule, current revision number, timestamp, approval
   placeholder, and revision log. Exclude secrets and private personal data.
   **Done when:** The full draft is ready to show.
6. **Get approval** — Show the exact draft in the current session and ask the
   user to approve or edit it. Wait for explicit approval of the exact text; if
   the user requests changes, revise and ask again. Do not write before
   approval. **Done when:** The user explicitly approves the complete text.
7. **Write and verify** — Write only the approved text to the canonical path
   with the write/edit tool; for a revision, update the latest section and
   append one revision-log entry. Read the file back and compare it with the
   approved text. **Done when:** The file exists at the exact path, matches the
   approved text, and its path and revision are reported; if writing or
   verification fails, stop and report the blocker.

### Definition sections

Use these fixed headings in every definition:

- `# Session Definition` — session identifier, current revision, approval
  timestamp, and one-line approved-change reason.
- `## Role rule` — state that the active agent profile is the only source of
  current role identity, earlier assistant turns are historical work, and after
  any agent switch the agent reads this definition and its own profile before
  acting.
- `## Goal` — the concrete outcome the user asked for.
- `## In scope` — work included in this session.
- `## Out of scope` — work excluded from this session.
- `## Success criteria` — observable conditions that show completion.
- `## Stop conditions` — events requiring a stop and user input.
- `## Constraints` — user-stated limits or requirements.
- `## Context pointers` — paths to `AGENTS.md`, specs, or other sources, not
  copied content.
- `## Revision log` — one line per revision with revision number, timestamp,
  approval, and one-line reason.

## Gates

- **Eligibility gate:** The active agent must have mode `primary` or `all`, not
  be Planner, and not be a subagent.
  - **Pass when:** The active agent is eligible.
  - **If it fails:** Stop; Planner asks the user to switch to an eligible
    agent, and a subagent returns to its parent.
- **Approval gate:** The exact definition text must have explicit user approval
  before any write.
  - **Pass when:** The user approves the shown text.
  - **If it fails:** Wait, revise the draft, and re-ask; never write unapproved
    text.
- **Existing-definition gate:** An existing canonical file must be used as-is,
  confirmed from the handoff, or revised only on explicit user request.
  - **Pass when:** The existing definition is confirmed or a revision is
    authorized.
  - **If it fails:** Stop and report the existing path; do not overwrite it.
- **Write gate:** The destination must be exactly the canonical path, the text
  must match the approved draft, and no secrets or private personal data may
  appear.
  - **Pass when:** All three conditions hold and the write succeeds.
  - **If it fails:** Stop and report the blocker; do not use shell or another
    path.
- **Verification gate:** The written file must read back matching the approved
  text.
  - **Pass when:** Read-back matches.
  - **If it fails:** Stop and report the mismatch.

## Hard stops

- Stop when the active agent is Planner or a subagent, or when the session
  identifier is unavailable.
- Stop when the target path is unwritable or permission is denied; do not
  substitute another location or shell.
- Stop when no explicit approval exists, an existing definition would be
  overwritten without authorization, or handed-off content does not match.
- Stop when required content is ungrounded, instructions conflict, or secrets
  or private personal data cannot be safely excluded. Report what is blocked.

## Completion check

- [ ] The active agent is eligible (mode `primary` or `all`, not Planner, not a
      subagent) and the canonical path was derived from the current session
      identifier.
- [ ] The user explicitly approved the exact definition text, and the file
      reads back matching it with the revision log updated.
- [ ] The exact path and revision are reported; no project file or secret was
      written.

## Supporting files

- **Not applicable.** No supporting files are required beside this `SKILL.md`.
