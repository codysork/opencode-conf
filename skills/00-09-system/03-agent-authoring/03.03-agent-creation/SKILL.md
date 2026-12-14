---
name: agent-creation
description: >-
  Creates or revises OpenCode V2 agent profiles. Use when defining, drafting,
  reviewing, or updating an agent's Markdown file, JSONC entry, prompt, mode,
  model, or permissions; not for general agent-system architecture or AGENTS.md
  instructions.
---

# OpenCode Agent Creation

Create or revise one OpenCode V2 agent profile for a defined role. Use
[AGENT_TEMPLATE.md](AGENT_TEMPLATE.md) as a starting point, not a required
prompt contract. Agent prompts are not Skills: do not impose Skill-style
input/output sections or a fixed task-trial count on agent profiles.

## Purpose and scope

- **Job:** Produce a clear, reviewable OpenCode agent profile and report its
  behavior, access, and validation status.
- **In scope:** Create or revise Markdown agent files in any target repository.
  Edit a JSONC `agents` entry only when explicitly requested and separately
  approved.
- **Out of scope:** General multi-agent architecture, `AGENTS.md` instructions,
  plugins, hooks, tools, policies, and unrelated application or configuration
  changes.
- **Use this when:** The user wants an OpenCode agent profile created or revised.

## Invocation

- **Choice:** Model-invoked.
- **Reason:** Requests to create or revise an agent should discover this
  workflow without requiring the user to remember its name.

## Inputs

- **Required:** The role or job, intended use, target repository, and requested
  change. Ask about unresolved decisions instead of guessing.
- **Choices to resolve:** Agent ID/path, mode, model, permission intent, and
  whether the user wants a Markdown file or a JSONC entry.
- **Context to inspect:** Applicable `AGENTS.md`, the existing profile if any,
  relevant OpenCode V2 documentation/schema, and accessible configuration
  needed to understand discovery and effective permissions. Do not read secrets.

## Outputs

- **Deliverable:** An approved new or revised profile, or a proposed draft when
  writing has not been approved.
- **Report:** Exact path, behavior-impact summary, effective mode/model/access
  findings, discovery result, scenario outcomes, and any unverified checks.

## Action limits

- **May do:** Read relevant project instructions and agent/configuration
  context; draft one agent profile; edit only its approved exact path.
- **Ask first:** Before each edit, show the exact path and a concise summary of
  behavioral effects, then get approval. Separately get approval for changes to
  mode, model, permissions, or any OpenCode configuration. Treat a JSONC edit
  as a configuration change even when it only adds an agent entry.
- **Must not do:** Infer mode, model, or permission intent; treat omitted
  permissions as read-only; write to an unapproved path; silently fall back to
  another location; or alter unrelated settings, policies, code, tests, or
  dependencies.
- **Location rule:** Use the target repository's `.opencode/agents/<name>.md`
  when requested. Use the user's `~/.opencode/agents/<name>.md` only when
  requested, and verify that OpenCode discovers it in the target repository.
  Do not describe that home path as a guaranteed global discovery root.
- **Enforcement:** Skill text does not enforce tool limits. OpenCode permissions
  are layered, and policies can hard-deny actions. Inspect the effective
  configuration; do not change permissions, policies, or other configuration
  without separate approval.

## Workflow

1. **Ground the task.** Read applicable repository instructions, the current
   profile, and current OpenCode V2 agent and permission documentation. Use the
   [research note](../../../../research/opencode-agent-creation.md) for cited
   background, not as a substitute for current docs. **Done when:** the target
   profile format, path, and relevant existing behavior are known.
2. **Resolve choices.** Clarify the role, discovery description, ID/path,
   intended mode, model, and permission behavior. Explain defaults when
   relevant; get decisions rather than silently accepting them. **Done when:**
   every behavior-affecting choice is explicit or the user has chosen the
   documented omission behavior.
3. **Inspect effective access.** Review accessible base, global, project, and
   agent-specific permission rules and applicable policies. OpenCode's base
   permissions are permissive; agent rules append to earlier rules, and later
   matching rules can change the result. A custom subagent uses its own
   permissions, not a subset of its parent's. **Done when:** the effective
   access is explained, or unknown layers are clearly reported and the user has
   chosen how to proceed.
4. **Draft the profile.** Use Markdown frontmatter plus a system-prompt body by
   default. Use JSONC only when requested. Keep one coherent role, useful
   selection cues, direct instructions, and relevant limits; include only
   prompt sections that suit this agent. **Done when:** the draft matches the
   role and contains no guessed mode, model, or access decisions.
5. **Present the edit gate.** Name each exact destination path and summarize
   what it creates or changes, including mode, model, permission, and
   configuration effects. Obtain path-and-impact approval, then separate
   approval for each behavior-affecting change. **Done when:** every proposed
   write and behavior change has the required approval.
6. **Write only the approved change.** Preserve unrelated content and settings.
   Do not copy the shared profile to a project path, or vice versa, as a
   fallback. **Done when:** only approved paths and content changed.
7. **Verify discovery and access.** In the target repository, use
   `opencode debug agents` when available. Confirm that the profile appears
   under the intended ID and inspect its effective mode, model, and permissions.
   If the selected location is not discovered, stop and ask; do not claim it is
   installed or silently write elsewhere. **Done when:** discovery and
   effective access are observed, or their status is explicitly pending.
8. **Evaluate behavior.** Choose scenarios based on this agent's role, intended
   mode, and risk. Check task success, tool/boundary behavior, and whether it
   stops or escalates appropriately. There is no universal scenario count.
   Record observed outcomes; do not invent tasks or results. **Done when:**
   selected scenarios have outcomes, or testing is reported as pending.
9. **Report readiness.** Separate completed checks from unrun checks. Do not
   call a profile validated when discovery, effective access, or required
   behavior evaluation remains unknown. **Done when:** the user can see what
   changed, what was tested, and what remains.

## Gates

- **Approval gate:** Pass only when the exact path and behavior summary are
  approved, with separate approval for mode, model, permissions, and config
  changes.
- **Discovery/access gate:** Pass only when the agent is observed in the target
  repository and effective permissions are reviewed. If unavailable, report
  pending; do not imply safety or successful discovery.
- **Behavior gate:** Pass when role- and risk-selected scenarios in the
  intended mode meet their stated criteria. No fixed count applies.

## Hard stops

- Stop if the target path, role, or behavior-affecting choices are unresolved.
- Stop before an unapproved mode, model, permission, or configuration change.
- Stop if instructions conflict or effective access cannot be represented
  accurately; report the missing context and ask how to proceed.
- Stop if a requested shared location is not discovered in its target repo.
  Offer alternatives only as proposals; do not write to them without exact-path
  approval.

## Completion check

- [ ] The profile contains one clear role and uses current V2 fields.
- [ ] Only exact-path-approved files changed; behavior approvals are recorded.
- [ ] Discovery and effective permissions were checked or marked pending.
- [ ] Role- and risk-selected scenario outcomes are reported, or testing is
  marked pending.

## Supporting files

- [AGENT_TEMPLATE.md](AGENT_TEMPLATE.md) — Copyable OpenCode V2 Markdown
  profile scaffold. Replace its placeholders before placing it in an agent
  directory.
