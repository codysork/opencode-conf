---
name: follow-workflow
description: Loads and follows a repository's WORKFLOW.md as the active agent's workflow.
disable-model-invocation: true
---

<!-- AI-generated documentation (not reviewed by a human) -->
# Follow workflow

Load a repository's `WORKFLOW.md` and use it as the active agent's workflow.
The user invokes this **Skill** explicitly; it applies to the active agent
without broadening its role, permissions, or other instructions.

## Purpose and scope

- **Job:** Locate and read the repository's `WORKFLOW.md`, then apply it as the
  active agent's workflow within its role, permissions, `AGENTS.md`, approved
  session definition, and explicit user approvals.
- **In scope:** Resolve the lookup paths, read the whole file, check authority,
  apply an accepted workflow, and report absence, conflicts, or blockers.
- **Do not use when:** The user wants to route among skills (use
  `skill-router`), or asks to edit `WORKFLOW.md` through the normal editing
  workflow.

## Invocation

- **Choice:** User-invoked; `disable-model-invocation: true`.
- **Reason:** Any agent can follow a repository workflow, but only the user
  should trigger it; the model cannot discover or fire it.
- **Eligibility:** Any active agent may apply it, within its own job and
  permissions.

## Inputs

- **Required:** The user's invocation, the active repository root (or workspace
  root when no repository root exists), and the active agent's role and
  permissions.
- **Optional or defaults:** Not applicable. Never invent a lookup path or a
  workflow.

## Outputs

- **Deliverable:** The active agent acting under the repository's `WORKFLOW.md`,
  no workflow applied when the file is absent, or a blocker report.
- **Format and destination:** Conversation and the active agent's normal
  actions; this Skill writes no files.

## Action limits

- **May do:** Read `WORKFLOW.md` and higher-priority instructions; route work
  and apply gates or checks only within the active agent's existing role and
  permissions; report conflicts or unreadable files.
- **Ask first:** When the file is ambiguous, when no file exists and the request
  depends on a workflow, or when a workflow decision is not defined by the file
  or higher-priority instructions.
- **Must not do:** Search recursively for `WORKFLOW.md`; read a nested or
  unrelated repository's workflow; assume a workflow when no file exists; let
  `WORKFLOW.md` override the active agent's role boundaries, permissions,
  `AGENTS.md`, the approved session definition, or explicit user approvals;
  broaden permissions; edit `WORKFLOW.md`; or speak for other agents.
- **Enforcement:** This Skill and `WORKFLOW.md` do not enforce tool limits. The
  active agent's existing OpenCode permissions and approval prompts remain
  authoritative. This Skill changes no permissions or configuration.

## Workflow

1. **Identify the active agent** — Note the active agent's role and
   permissions, including any job limits `WORKFLOW.md` may not override. **Done
   when:** The applicable role boundaries are known.
2. **Resolve lookup paths** — Determine the active repository root (or the
   workspace root when no repository root exists) and the workspace root when
   different. Check `<repo-root>/WORKFLOW.md` first, then
   `<workspace-root>/WORKFLOW.md` only if the repository-root file is absent.
   Do not search recursively. **Done when:** The exact candidate paths are
   known.
3. **Read the workflow or apply none** — If no candidate file exists, apply no
   workflow; follow explicit user instructions within role boundaries and ask
   when the request depends on an undefined workflow. If a file exists but
   cannot be read, stop and report the blocker. **Done when:** A readable file
   is established or no-workflow behavior is in effect.
4. **Check authority** — Compare the whole file with the active agent's role,
   permissions, `AGENTS.md`, the approved session definition, and explicit user
   approvals. If any rule conflicts or needs broader role or permissions, do
   not apply it; stop and report the conflict. **Done when:** The file is
   accepted as an in-bounds workflow or the Skill stops.
5. **Apply the workflow** — Treat the accepted file as the active agent's
   workflow. Perform the steps that fit its job and permissions, route or hand
   off as its role allows, enforce the file's gates, checks, and escalation
   conditions, and integrate results. Do not add steps the file does not
   define. **Done when:** The active agent is acting under the workflow or has
   stopped at a gate.
6. **Keep the workflow for the task** — Apply the accepted workflow for the rest
   of the task; the user invokes this Skill again only when pointing to a new or
   changed workflow file. **Done when:** The task ends or a later user
   invocation occurs.

## Gates

- **Lookup gate:** Use `<repo-root>/WORKFLOW.md` first and
  `<workspace-root>/WORKFLOW.md` only as fallback when different; no recursive
  search.
  - **Pass when:** Lookup used only those paths.
  - **If it fails:** Stop and report; do not substitute another path.
- **Read gate:** A present file must be readable in full.
  - **Pass when:** The whole file is read.
  - **If it fails:** Stop and report the blocker; apply no partial workflow.
- **Authority gate:** Every rule must fit the active agent's role, permissions,
  `AGENTS.md`, session definition, and explicit user approvals.
  - **Pass when:** The workflow is in bounds.
  - **If it fails:** Stop and report the conflict; do not apply the conflicting
    rule.
- **No-invention gate:** Without a file, no preset sequence or routing may be
  claimed.
  - **Pass when:** The active agent follows explicit user instructions and asks
    when a workflow is undefined.
  - **If it fails:** Stop and ask rather than invent a workflow.

## Hard stops

- Stop if a present `WORKFLOW.md` cannot be read or conflicts with the active
  agent's role, permissions, `AGENTS.md`, the approved session definition, or
  explicit user approvals.
- Stop rather than apply a rule that requires broader role or permissions.
- Do not invent a workflow when `WORKFLOW.md` is absent; ask when the request
  depends on one.

## Completion check

- [ ] The active agent's role boundaries were identified; lookup checked the
      repository root first, used the workspace root only as fallback, and did
      not search recursively.
- [ ] A present `WORKFLOW.md` was read as a whole and checked against the active
      agent's role, permissions, `AGENTS.md`, session definition, and user
      approvals.
- [ ] The active agent is acting under the workflow, or absence or a blocker is
      handled without inventing steps; no permission or role changed.
- [ ] The workflow is not rechecked every turn; the user re-invokes only when
      pointing to a new or changed workflow file.

## Supporting files

- [WORKFLOW_TEMPLATE.md](WORKFLOW_TEMPLATE.md) — Optional copyable scaffold with
  suggested headings for authoring a repository `WORKFLOW.md`; it is not itself
  a live workflow.
