---
name: skill-router
description: >-
  Routes the active agent to skills by invocation reach and agent job. Use at
  task start, when changing repositories, or when unsure which skill fits a task.
---

# Skill router

Route the active **Agent** to the **Skills** that fit its job. Present what the
active agent can load itself, then what only the user can invoke, and prompt
the user to invoke `follow-workflow` when the active repository has a
`WORKFLOW.md`. When **Manager** is active, route across every primary agent's
job groups so Manager sees which Skills belong to each agent and how to route
work to them.

## Purpose and scope

- **Job:** Name the **Skills** that fit the active agent's job, ordered by
  invocation reach and then agent job, prompt for `follow-workflow` when a
  repository workflow exists, and when **Manager** is active show which Skills
  belong to every primary agent and how to route work to them.
- **In scope:** Report model-invoked skills from the always-loaded **Skill
  catalog**, report user-invoked skills the user must start, check for a
  repository `WORKFLOW.md` before routing other work, and for Manager show all
  primary-agent job groups.
- **Do not use when:** The user wants the full idea-to-ship flow map; ask the
  user to invoke `ask-matt`. Do not use this Skill to load another Skill for
  the active agent.

## Invocation

- **Choice:** Model-invoked.
- **Reason:** Any active agent needs an on-demand route from its job to the
  matching Skills, including user-invoked Skills the model cannot discover.

## Inputs

- **Required:** The active agent's job, the current task and repository, and the
  always-loaded Skill catalog for model-invoked descriptions; when Manager is
  active, every primary-agent job group.
- **Optional or defaults:** Not applicable.

## Outputs

- **Deliverable:** Matching Skills grouped by invocation reach and agent job,
  plus a `follow-workflow` prompt when a `WORKFLOW.md` is present. When Manager
  is active, every primary agent's Skills appear with the routing action for
  each.
- **Format and destination:** Conversation guidance; this Skill writes no
  files.

## Action limits

- **May do:** Read this routing table, check whether the active repository has a
  `WORKFLOW.md` at the repository root (or workspace root as fallback), ask the
  user to invoke user-invoked Skills, and when Manager is active route another
  primary agent's Skills by handoff, asking the user to switch to that agent,
  or launching that agent as a subagent **Worker** (experimental).
- **Ask first:** Ask the user to invoke a user-invoked Skill; never claim the
  active agent can invoke it. Get the user's agreement under the active role
  and workflow rules before Manager handoff, switch, or subagent routing.
- **Must not do:** Load a user-invoked Skill, assume a Skill's trigger matches,
  invent a Skill name, load another primary agent's job-group Skill directly
  when Manager is active, search recursively for `WORKFLOW.md`, let this table
  override the active agent's role or permissions, or edit Skills or workflows.
- **Enforcement:** Skill text does not enforce tool limits. The active agent's
  profile and OpenCode permissions remain authoritative. This Skill changes no
  permissions or configuration.

## Workflow

1. **Check for a repository workflow** — Look for `WORKFLOW.md` at the active
   repository root, then at the workspace root only if the repository-root file
   is absent; never search recursively. If a file exists and `follow-workflow`
   is not loaded, ask the user to invoke `follow-workflow`. If no file exists,
   apply no predefined workflow and continue. **Done when:** The workflow
   prompt is given or absence is established.
2. **Identify invocation reach** — Separate the model-invoked **Skills** in the
   always-loaded catalog, which the active agent can load, from the
   user-invoked Skills below, which only the user can invoke. **Done when:**
   Both reach groups are clear.
3. **Match the active agent's job** — For any agent other than **Manager**, use
   the active agent's job group and the **All agents** group; treat a skill
   listed under another agent's job as a handoff or user request, not a direct
   load. For **Manager**, use every primary agent's job group plus **All
   agents**: Manager may load model-invoked Skills only from its own group and
   **All agents**; for another primary agent's model-invoked Skill, name that
   agent and route the work by handoff, asking the user to switch to that
   agent, or launching that agent as a subagent **Worker** (experimental); for
   user-invoked Skills, ask the user to invoke them and name the owning agent.
   **Done when:** The matching groups are selected and, for Manager, every
   primary agent's Skills are identified with their routing action.
4. **Route the matching Skills** — Name each matching Skill and its action:
   load it, ask the user to invoke it, or, for Manager routing another primary
   agent's Skill, hand off to that agent, ask the user to switch to that agent,
   or launch that agent as a subagent **Worker** (experimental). Act only when
   the Skill's trigger matches the task. **Done when:** The matched Skills and
   routing actions are reported.

## Gates

- **Workflow gate:** Check for `WORKFLOW.md` at the repository root first and
  the workspace root only as fallback; ask the user to invoke `follow-workflow`
  when found and not yet loaded.
  - **Pass when:** The check used only those paths and the user was prompted or
    absence was established.
  - **If it fails:** Stop and report; do not substitute another path or assume a
    workflow.
- **Reach gate:** User-invoked Skills are listed but cannot be loaded by the
  model.
  - **Pass when:** The active agent loads model-invoked Skills and asks the user
    for user-invoked ones.
  - **If it fails:** Stop and correct the claim; never pretend to load a
    user-invoked Skill.
- **Job gate:** For an agent other than Manager, in-scope jobs are the active
  agent's job group and **All agents**. For Manager, in-scope jobs are Manager,
  **All agents**, and — for routing only, not loading — every other primary
  agent's job group; Manager never loads another agent's model-invoked Skill
  directly and routes that agent's work by handoff, user switch, or subagent
  **Worker** (experimental).
  - **Pass when:** Every chosen Skill fits the active agent's job and role, and
    for Manager every routed Skill names its owning agent and routing action.
  - **If it fails:** Hand off, ask the user, or ask the user to switch rather
    than loading it.
- **Authority gate:** This table does not broaden the active agent's role,
  permissions, `AGENTS.md`, or the approved session definition.
  - **Pass when:** Every action stays in bounds.
  - **If it fails:** Stop and report the conflict.

## Hard stops

- Stop if asked to load a user-invoked Skill; ask the user to invoke it instead.
- Stop if a `WORKFLOW.md` exists but the workflow is needed and the user has not
  invoked `follow-workflow`; do not reconstruct or invent the workflow.
- Stop if a request needs to load a Skill outside the active agent's job or
  permissions, or if no listed Skill fits.
- Do not search recursively for `WORKFLOW.md` or broader Skill locations.

## Completion check

- [ ] `WORKFLOW.md` was checked at the repository root with workspace-root
      fallback only, and the user was asked to invoke `follow-workflow` when
      needed.
- [ ] Matching Skills were grouped by invocation reach and agent job; no
      user-invoked Skill was claimed loadable.
- [ ] When the active agent was Manager, every primary agent's Skills were shown
      with a routing action, and no Skill outside Manager or **All agents** was
      claimed loadable by Manager.
- [ ] No role, permission, configuration, or file was changed.

## Skills the active agent can load

Model-invoked, in the always-loaded Skill catalog. Deprecated skills are omitted.

When the active agent is **Manager**, every job group in both tables below is in
scope for routing: Manager may load model-invoked Skills only under **Manager**
and **All agents**, and routes another primary agent's model-invoked Skill by
handoff, asking the user to switch to that agent, or launching that agent as a
subagent **Worker** (experimental).

### All agents

- `skill-router` — routes the active agent to Skills by reach and job.
- `session-definition` — defines or revises the session definition; primary
  agents other than Planner.
- `slow-down` — one change unit at a time before multi-file edits or refactors.
- `explain-code` — explains existing code from repository evidence.
- `show-me` — creates an SVG visual to explain a concept or plan.

### Manager

- `ci-spec-gate` — maps requirements to tests and assesses CI gates.
- `human-review` — prepares human-review packets.
- `clean-refactor` — assesses cleanup and routes approved refactors to Builder.
- `code-docs` — assesses comments and API documentation; routes edits to Scribe.
- `version-changelog` — assesses release notes; routes edits to Scribe.
- `contradiction-audit` — audits requirements and docs for contradictions.
- `wizard` — authors one-off Bash wizard utility scripts.

### Planner

- `algorithm-design` — plans algorithms, correctness, complexity, and harnesses.
- `brainstorming` — develops and stress-tests ideas before implementation.
- `contingency-plan` — prepares triggers, actions, fallbacks, and review points.
- `devils-advocate` — presents the strongest fair counterargument.
- `domain-modeling` — sharpens the domain model, glossary, and ADRs.
- `grill-with-docs` — grills a design while recording glossary terms and ADRs.
- `grilling` — interviews the user to a shared understanding.
- `motivational-interviewing` — explores a change without pressure.
- `research` — investigates primary sources and captures a Markdown finding.
- `sdd-json-spec` — creates machine-validated JSON specifications.
- `sdd-yaml-spec` — creates machine-validated YAML specifications.
- `seven-whys` — runs a reflective journaling exercise.
- `shoot-me-down` — stress-tests an idea at decision gates.
- `thinking-exercise` — selects a thinking exercise for a bottleneck.

### Scribe

- `agent-creation` — creates or revises OpenCode agent profiles.
- `code-docs` — writes docstrings and comments in the project's style.
- `concise-docs` — shortens documentation while preserving standard grammar.
- `domain-modeling` — sharpens the domain model, glossary, and ADRs.
- `johnny-decimal` — assigns areas, categories, and IDs.
- `sdd-json-spec` — creates machine-validated JSON specifications.
- `sdd-yaml-spec` — creates machine-validated YAML specifications.
- `skill-creation` — creates and reviews OpenCode Skills.
- `version-changelog` — prepares release notes and version metadata.
- `writing-for-agents` — writes documents agents consume predictably.

### Tester

- `tdd` — builds behavior tests test-first against agreed seams.

### Builder

- `algorithm-design` — plans algorithms, correctness, complexity, and harnesses.
- `clean-refactor` — refactors toward clean code without behavior change.
- `de-slop` — audits and removes low-value AI-generated code.
- `implement-skeleton` — fills an existing skeleton without reshaping it.
- `prototype` — builds a throwaway prototype to answer a design question.
- `skeleton` — creates minimal code structure and interfaces.
- `tdd` — builds behavior tests test-first against agreed seams.

### Reviewer

- `clean-refactor` — assesses behavior-preserving cleanup.
- `code-review` — reviews a change on Standards and Spec axes.
- `contradiction-audit` — audits requirements and docs for contradictions.
- `de-slop` — audits and removes low-value AI-generated code.
- `diagnosing-bugs` — diagnoses hard bugs and performance regressions.
- `human-review` — prepares human-review packets.

## Skills only the user can invoke

User-invoked: ask the user to invoke these. When the active agent is **Manager**,
include every job group below, name the owning agent, and ask the user to
invoke the Skill.

### All agents

- `ask-matt` — the full idea-to-ship flow map.
- `check-mental-map` — quizzes the developer's mental map of the repo.
- `follow-workflow` — loads the repository's `WORKFLOW.md`; ask when a
  repository has one and no workflow is loaded.
- `handoff` — writes a portable handoff document.
- `pickup-handoff` — resumes work from a handoff document.
- `retro` — reviews the session and proposes environment improvements.
- `session-cleanup` — deletes the current session definition after
  confirmation; primary agents other than Planner.
- `teach` — teaches a topic across sessions.
- `the-fuck` — light reset for isolated drift.
- `to-chatbot` — writes a handoff for a chatbot.
- `wait-what` — re-pitches a message that did not land.
- `what-in-the-actual-fuck` — recovery for continued failure.

### Planner

- `grill-me` — stateless design interview.
- `improve-codebase-architecture` — finds and grills architecture deepening.
- `to-tickets` — splits a plan or spec into buildable tickets.
- `wayfinder` — plans work too large for one session.

### Scribe

- `extreme-concise-docs` — deliberately grammar-sacrificing compression.
- `setup-matt-pocock-skills` — configures the repo for engineering skills.
- `to-spec` — turns the conversation into a published spec.

### Builder

- `implement` — builds work from a spec or ticket.

## Supporting files

- **Not applicable.** No supporting files are required beside this `SKILL.md`.
