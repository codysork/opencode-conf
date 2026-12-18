---
name: follow-workflow
description: Loads a repository's WORKFLOW.md, displays its Workflow steps, and tracks the current step.
disable-model-invocation: true
---

<!-- AI-generated documentation (not reviewed by a human) -->
# Follow workflow

Load a repository's `WORKFLOW.md`, display its **Workflow steps**, and track
where the current work fits within them. The user invokes this **Skill**
explicitly; it applies to **Manager**, which orchestrates the Workflow and its
Workers, without broadening Manager's role, permissions, or other instructions.

<!-- AI-generated documentation (not reviewed by a human) -->
## Purpose and scope

- **Job:** Locate and read the repository's `WORKFLOW.md`, display its
  **Workflow steps** and the current step position, and apply the workflow
  within Manager's role, permissions, `AGENTS.md`, approved session definition,
  and explicit user approvals.
- **In scope:** Resolve the lookup paths, read the whole file, check authority,
  find the explicit step list, determine the current step(s), display the full
  workflow or outline, apply an accepted workflow, and report absence,
  conflicts, or blockers.
- **Do not use when:** The user wants to route among skills (use
  `skill-router`), or asks to edit `WORKFLOW.md` through the normal editing
  workflow.

<!-- AI-generated documentation (not reviewed by a human) -->
## Invocation

- **Choice:** User-invoked; `disable-model-invocation: true`.
- **Reason:** Manager orchestrates a repository workflow; only the user should
  trigger the loader, so the model cannot discover or fire it.
- **Eligibility:** Manager only. Other agents receive Workflow step assignments
  from Manager and do not apply this Skill.

<!-- AI-generated documentation (not reviewed by a human) -->
## Inputs

- **Required:** The user's invocation, the active repository root (or workspace
  root when no repository root exists), Manager's role and permissions, and the
  current request or conversation state for the step position.
- **Optional or defaults:** Not applicable. Never invent a lookup path, a
  workflow, or a step the file does not define.

<!-- AI-generated documentation (not reviewed by a human) -->
## Outputs

- **Deliverable:** A full or outlined display of the repository's `WORKFLOW.md`
  steps with the current step(s) marked; Manager acting under the workflow and
  assigning Workers; no workflow applied when the file is absent; or a blocker
  report.
- **Format and destination:** Conversation and Manager's normal actions; this
  Skill writes no files.

<!-- AI-generated documentation (not reviewed by a human) -->
## Action limits

- **May do:** Read `WORKFLOW.md` and higher-priority instructions; use the
  file's explicit steps and agents; infer the current step(s) from the user's
  request and conversation; display the full workflow or outline; route work
  and apply gates or checks only within Manager's existing role and
  permissions; report conflicts or unreadable files.
- **Ask first:** When the file is ambiguous; when no file exists and the
  request depends on a workflow; when no step is named and the request matches
  none of the default step types; or when a workflow decision is not defined by
  the file or higher-priority instructions.
- **Must not do:** Search recursively for `WORKFLOW.md`; read a nested or
  unrelated repository's workflow; assume a workflow when no file exists;
  invent steps, agents, transitions, loops, or a step list the file does not
  define; let `WORKFLOW.md` override Manager's role boundaries, permissions,
  `AGENTS.md`, the approved session definition, or explicit user approvals;
  broaden permissions; edit `WORKFLOW.md`; start simultaneous work without a
  user request; or speak for other agents.
- **Enforcement:** This Skill and `WORKFLOW.md` do not enforce tool limits.
  Manager's existing OpenCode permissions and approval prompts remain
  authoritative. This Skill changes no permissions or configuration.

<!-- AI-generated documentation (not reviewed by a human) -->
## Workflow

1. **Confirm the active agent** — Confirm the active agent is Manager and note
   Manager's role and permissions, including any job limits `WORKFLOW.md` may
   not override. If the active agent is not Manager, stop and report. **Done
   when:** Manager's role boundaries are known.
2. **Resolve lookup paths** — Determine the active repository root (or the
   workspace root when no repository root exists) and the workspace root when
   different. Check `<repo-root>/WORKFLOW.md` first, then
   `<workspace-root>/WORKFLOW.md` only if the repository-root file is absent.
   Do not search recursively. **Done when:** The exact candidate paths are
   known.
3. **Read the workflow or apply none** — If no candidate file exists, apply no
   workflow and display none; follow explicit user instructions within role
   boundaries and ask when the request depends on an undefined workflow. If a
   file exists but cannot be read, stop and report the blocker. **Done when:** A
   readable file is established or no-workflow behavior is in effect.
4. **Check authority** — Compare the whole file with Manager's role,
   permissions, `AGENTS.md`, the approved session definition, and explicit user
   approvals. If any rule conflicts or needs broader role or permissions, do
   not apply it; stop and report the conflict. **Done when:** The file is
   accepted as an in-bounds workflow or the Skill stops.
5. **Read the steps and determine the current step(s)** — Use the workflow's
   explicit step list, such as the `## Steps` section or another numbered stage
   list. If the file has no explicit steps, do not invent them; treat its main
   headings as an outline and label the position “no explicit step”. Determine
   the current step(s) from an explicit mention in the user's request or the
   conversation. If none is mentioned yet, show Step 0 Setup (preliminary) but
   mark it current only when repository or environment readiness is being
   established; otherwise mark Planning for new or design work, Review for
   review or audit work, or Housekeeping for cleanup or maintenance work, and
   ask if none applies. Mark multiple current steps only when the user requested
   simultaneous steps. **Done when:** The step list and current step(s) are
   known or the need is reported.
6. **Display the workflow and position** — On the first call for a given
   workflow path and content in the session, display the full workflow: every
   explicit step with its agent(s) and explanatory text. On every later call,
   display a concise outline: numbered step names and agents with current
   step(s) marked. Display the full workflow again when the path or content
   changes. Do not re-print non-step reference sections in the outline. On
   every call, show where the current step(s) fit. At the beginning of each
   Workflow step, display the outline marking that step in progress; at the
   end, mark it completed and name the next step, loop return, or finish. For
   simultaneous steps, display each active step's start and end. **Done when:**
   The display is shown and its markers match the work.
7. **Apply the workflow** — Treat the accepted file as Manager's workflow.
   Perform the steps that fit Manager's job and permissions, route or hand off
   work as the role allows, assign Workers, enforce the file's gates, checks,
   loop behavior, and escalation conditions, and integrate results. Do not add
   steps the file does not define. Run parallel steps only at the user's
   request under the file's rules and without broadening permissions. **Done
   when:** Manager is acting under the workflow and assigning Workers, or has
   stopped at a gate.
8. **Re-read on each call and keep the position** — Each explicit call re-reads
   the current file and re-checks authority. If the path or content changed,
   display the full workflow and revalidate before continuing; otherwise keep
   applying the accepted workflow without restarting completed steps. Continue
   showing the step start/end displays as work moves through the workflow.
   **Done when:** The call is handled without a reset or the workflow is no
   longer applicable.

<!-- AI-generated documentation (not reviewed by a human) -->
## Gates

- **Lookup gate:** Use `<repo-root>/WORKFLOW.md` first and
  `<workspace-root>/WORKFLOW.md` only as fallback when different; no recursive
  search.
  - **Pass when:** Lookup used only those paths.
  - **If it fails:** Stop and report; do not substitute another path.
- **Read gate:** A present file must be readable in full.
  - **Pass when:** The whole file is read.
  - **If it fails:** Stop and report the blocker; apply no partial workflow.
- **Eligibility gate:** Only Manager may apply this Skill; other agents receive
  Workflow step assignments from Manager.
  - **Pass when:** The active agent is Manager.
  - **If it fails:** Stop and report; do not apply the Workflow.
- **Authority gate:** Every rule must fit Manager's role, permissions,
  `AGENTS.md`, session definition, and explicit user approvals.
  - **Pass when:** The workflow is in bounds.
  - **If it fails:** Stop and report the conflict; do not apply the conflicting
    rule.
- **Step gate:** Use only steps the workflow defines; never invent a step,
  agent, order, or loop.
  - **Pass when:** The step list comes from the file, or its absence is labeled
    “no explicit step”.
  - **If it fails:** Stop and report the missing definition.
- **Display gate:** Show the full workflow on first load for a path and content
  in the session, then the outline; show step start/end displays and current
  markers, with multiple current steps only for user-requested simultaneous
  work; apply the default step rules when none is named.
  - **Pass when:** Displays and markers match those rules.
  - **If it fails:** Correct the display before continuing.
- **No-invention gate:** Without a file, no preset sequence, routing, or step
  display may be claimed.
  - **Pass when:** Manager follows explicit user instructions and asks when a
    workflow is undefined.
  - **If it fails:** Stop and ask rather than invent a workflow.

<!-- AI-generated documentation (not reviewed by a human) -->
## Hard stops

- Stop if the active agent is not Manager.
- Stop if a present `WORKFLOW.md` cannot be read or conflicts with Manager's
  role, permissions, `AGENTS.md`, the approved session definition, or explicit
  user approvals.
- Stop rather than apply a rule that requires broader role or permissions.
- Do not invent a workflow when `WORKFLOW.md` is absent; ask when the request
  depends on one.
- Do not invent steps, agents, order, loops, or a step position the file does
  not define; report the missing explicit step instead.
- Do not start simultaneous work without the user's request or broaden
  permissions to do it.

<!-- AI-generated documentation (not reviewed by a human) -->
## Completion check

- [ ] The active agent was confirmed as Manager, and Manager's role boundaries
      were identified; lookup checked the repository root first, used the
      workspace root only as fallback, and did not search recursively.
- [ ] A present `WORKFLOW.md` was read as a whole and checked against Manager's
      role, permissions, `AGENTS.md`, session definition, and user approvals.
- [ ] The explicit step list and current step(s) came from the file and work;
      the first display was full, later displays were outlined, and step
      start/end and simultaneous-step markers are correct.
- [ ] No default step was invented; Planning, Review, Housekeeping, or
      preliminary Setup was marked only by the agreed rules.
- [ ] Each call re-read the file without restarting completed steps; Manager
      acts under the workflow or absence or a blocker is handled without
      inventing steps; no permission or role changed.

## Supporting files

- [WORKFLOW_TEMPLATE.md](WORKFLOW_TEMPLATE.md) — Optional copyable scaffold with
  suggested headings for authoring a repository `WORKFLOW.md`; it is not itself
  a live workflow.
