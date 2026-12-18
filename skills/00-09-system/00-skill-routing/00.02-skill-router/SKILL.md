---
name: skill-router
description: >-
  Routes the active agent to skills by ownership and invocation reach using the
  repository-root ROUTING.md. Use at task start, when changing repositories, or
  when unsure which skill fits a task.
---

<!-- AI-generated documentation (not reviewed by a human) -->
# Skill router

<!-- AI-generated documentation (not reviewed by a human) -->
Use the repository-root `ROUTING.md` to route the active **Agent** to the
**Skills** it may load. Present what the active agent can load itself, then
what only the user can invoke. When **Manager** is active, route across every
primary agent's skills so Manager sees which Skills belong to each agent and
how to route work to them. Prompt for `follow-workflow` only when Manager is
active and the active repository has a `WORKFLOW.md`.

## Purpose and scope

<!-- AI-generated documentation (not reviewed by a human) -->
- **Job:** Name the **Skills** that fit the active agent's job from
  `ROUTING.md`, ordered by invocation reach and owning agent; prompt Manager to
  request `follow-workflow` when a repository workflow exists; and when
  **Manager** is active show which Skills belong to every primary agent and how
  to route work to them.
- **In scope:** Read and validate `ROUTING.md` against the installed
  `skills/**/SKILL.md` inventory, report model-invoked and user-invoked
  Skills, check for a repository `WORKFLOW.md` before routing other work, and
  for Manager show all primary-agent ownership.
- **Do not use when:** The user wants the full idea-to-ship flow map; ask the
  user to invoke `ask-matt`. Do not use this Skill to load another Skill for
  the active agent.

## Invocation

- **Choice:** Model-invoked.
- **Reason:** Any active agent needs an on-demand route from its job to the
  matching Skills, including user-invoked Skills the model cannot discover.

## Inputs

<!-- AI-generated documentation (not reviewed by a human) -->
- **Required:** The active agent's job, the current task and repository,
  `ROUTING.md` at the skill-library root (the repository root containing
  `skills/`), the installed `skills/**/SKILL.md` inventory and frontmatter, and
  the always-loaded Skill catalog for model-invoked descriptions; when Manager
  is active, every primary-agent ownership row.
- **Optional or defaults:** Not applicable.

## Outputs

<!-- AI-generated documentation (not reviewed by a human) -->
- **Deliverable:** Matching Skills grouped by invocation reach and owning
  agent, plus Manager's `follow-workflow` prompt when a `WORKFLOW.md` is
  present. When Manager is active, every primary agent's Skills appear with the
  routing action for each.
- **Format and destination:** Conversation guidance; this Skill writes no
  files.

## Action limits

<!-- AI-generated documentation (not reviewed by a human) -->
- **May do:** Read `ROUTING.md` and `skills/**/SKILL.md` frontmatter, check
  whether the active repository has a `WORKFLOW.md` at the repository root (or
  workspace root as fallback), ask the user to invoke user-invoked Skills, and
  when Manager is active route another primary agent's Skills by handoff,
  asking the user to switch to that agent, or launching that agent as a
  subagent **Worker** (experimental).
- **Ask first:** Ask the user to invoke a user-invoked Skill; never claim the
  active agent can invoke it. Get the user's agreement under the active role
  and workflow rules before Manager handoff, switch, or subagent routing.
- **Must not do:** Load a user-invoked Skill, assume a Skill's trigger matches,
  invent a Skill name, load another primary agent's Skill directly when
  Manager is active, search recursively for `WORKFLOW.md`, let `ROUTING.md`
  override the active agent's role or permissions, or edit Skills, workflows,
  or `ROUTING.md`. Do not route on an unvalidated or stale `ROUTING.md`.
- **Enforcement:** Skill text does not enforce tool limits. The active agent's
  profile and OpenCode permissions remain authoritative. This Skill changes no
  permissions or configuration.

## Workflow

<!-- AI-generated documentation (not reviewed by a human) -->
1. **Load and validate `ROUTING.md`** — Read `ROUTING.md` at the skill-library
   root. Enumerate installed `skills/**/SKILL.md` files, excluding
   `91-deprecated`, and compare the table rows with the files and frontmatter.
   Report and stop before routing if any Skill ID is missing, extra, or
   duplicated; any agent name is not `Manager`, `Planner`, `Scribe`, `Tester`,
   `Builder`, or `Reviewer`; any Invocation disagrees with the skill's YAML
   frontmatter (a true `disable-model-invocation` means `user`; otherwise
   `model`); or any Purpose is empty. **Done when:** The table matches the
   inventory or a mismatch is reported.
2. **Check for a repository workflow** — Look for `WORKFLOW.md` at the active
   repository root, then at the workspace root only if the repository-root file
   is absent; never search recursively. If a file exists, `follow-workflow` is
   not loaded, and the active agent is Manager, ask the user to invoke
   `follow-workflow`. If no file exists, continue without a predefined
   workflow. **Done when:** Manager's prompt is given or absence is
   established.
3. **Identify reach and ownership** — Using the validated `ROUTING.md`, separate
   model-invoked Skills from user-invoked Skills. The active agent may load only
   rows listing it in Agents. For Manager, Manager may load only rows listing
   Manager; for another primary agent's Skill, name that agent and route the
   work by handoff, asking the user to switch to that agent, or launching that
   agent as a subagent **Worker** (experimental); for user-invoked Skills, ask
   the user to invoke them and name the owning agent. **Done when:** The
   matching rows and routing actions are identified.
4. **Route the matching Skills** — Match the active agent's job and current
   task against Skill IDs, Purposes, and catalog descriptions. Name each
   matching Skill and its action: load it, ask the user to invoke it, or, for
   Manager routing another primary agent's Skill, hand off to that agent, ask
   the user to switch to that agent, or launch that agent as a subagent
   **Worker** (experimental). Act only when the Skill's trigger matches the
   task. **Done when:** The matched Skills and routing actions are reported.

## Gates

<!-- AI-generated documentation (not reviewed by a human) -->
- **Routing gate:** `ROUTING.md` must exist, be readable, and match the
  installed `skills/**/SKILL.md` inventory and frontmatter.
  - **Pass when:** The table is complete and consistent.
  - **If it fails:** Report every mismatch and stop before routing; never guess
    an owner or invocation reach.
- **Workflow gate:** Check for `WORKFLOW.md` at the repository root first and
  the workspace root only as fallback. Only Manager asks the user to invoke
  `follow-workflow` when found and not yet loaded.
  - **Pass when:** The check used only those paths and Manager was prompted or
    absence was established.
  - **If it fails:** Stop and report; do not substitute another path or assume a
    workflow.
- **Reach gate:** User-invoked Skills are listed but cannot be loaded by the
  model.
  - **Pass when:** The active agent loads model-invoked Skills and asks the user
    for user-invoked ones.
  - **If it fails:** Stop and correct the claim; never pretend to load a
    user-invoked Skill.
- **Ownership gate:** An agent may load only Skills whose `ROUTING.md` row lists
  that agent. Manager may route another primary agent's work by handoff, user
  switch, or subagent **Worker** (experimental) but must not load that Skill
  directly.
  - **Pass when:** Every chosen Skill lists the active agent, and every Manager
    route names the owning agent and action.
  - **If it fails:** Hand off, ask the user, or ask the user to switch rather
    than loading it.
- **Authority gate:** `ROUTING.md` and this Skill do not broaden the active
  agent's role, permissions, `AGENTS.md`, or the approved session definition.
  - **Pass when:** Every action stays in bounds.
  - **If it fails:** Stop and report the conflict.

## Hard stops

<!-- AI-generated documentation (not reviewed by a human) -->
- Stop if `ROUTING.md` is missing, unreadable, or inconsistent with the
  installed Skill inventory; report the mismatch and do not route.
- Stop if asked to load a user-invoked Skill; ask the user to invoke it instead.
- Stop if a `WORKFLOW.md` exists but the workflow is needed and the user has not
  invoked `follow-workflow`; do not reconstruct or invent the workflow.
- Stop if a request needs to load a Skill whose row does not list the active
  agent or permissions, or if no listed Skill fits.
- Do not search recursively for `WORKFLOW.md` or broader Skill locations.
- Do not edit `ROUTING.md`, Skills, or workflows.

## Completion check

<!-- AI-generated documentation (not reviewed by a human) -->
- [ ] `ROUTING.md` was read and validated against `skills/**/SKILL.md`
      frontmatter; mismatches were reported and no routing used stale data.
- [ ] `WORKFLOW.md` was checked at the repository root with workspace-root
      fallback only, and only Manager was prompted to invoke `follow-workflow`
      when needed.
- [ ] Matching Skills were grouped by invocation reach and owning agent; no
      user-invoked Skill was claimed loadable.
- [ ] When Manager was active, every primary agent's Skills were shown with a
      routing action, and no Skill whose row omits Manager was claimed loadable
      by Manager.
- [ ] No role, permission, configuration, or file was changed.
