---
name: skill-creation
description: >-
  Guides OpenCode Skill creation and review. Use when creating a Skill or
  revising its scope, triggers, invocation, placement, or review.
---

# Skill Creation

Create one coherent, discoverable, bounded OpenCode Skill. This Skill owns the
creation lifecycle; [writing-for-agents](../03.02-writing-for-agents/SKILL.md)
owns writing mechanics. The overlap is intentional.

<!-- AI-generated documentation (not reviewed by a human) -->
## Rules

- Give each Skill one coherent job; split unrelated jobs or workflows. Define
  its job, triggers, invocation, inputs, outputs, action limits, ordered
  workflow, gates, hard stops, and observable completion check.
- The folder path supplies the path-derived ID (for example, `NN.NN-name`);
  frontmatter `name` is its display label. See
  [OpenCode Skills docs](https://opencode.ai/docs/skills/).
- Every non-deprecated Skill appears once in the repository-root `ROUTING.md`
  with its Skill ID, owning primary agents, brief purpose, and invocation
  reach. Update `ROUTING.md` when creating, renaming, or deprecating a Skill,
  and keep its Invocation equal to the `SKILL.md` frontmatter; report any
  mismatch instead of claiming success.
- For model-invoked Skills, use the description as the discovery pointer: write
  a third-person statement of the work and trigger branches; add exclusions
  only when useful. For user-invoked Skills, set
  `disable-model-invocation: true` and use a human-facing summary without
  trigger lists. Follow
  [SKILL-MECHANICS.md](../03.02-writing-for-agents/SKILL-MECHANICS.md).
- Skill text guides behavior but does not enforce tool limits. Verify needed
  boundaries against OpenCode
  [permissions and policies](https://opencode.ai/docs/permissions/). Any
  permission or policy edit is a separate behavior-affecting change: explain
  its effects and get separate approval before editing.
- Keep supporting files beside `SKILL.md`, link each directly, and avoid
  nested reference chains. Use [SKILL_TEMPLATE.md](./SKILL_TEMPLATE.md) and
  [SKILL_EXAMPLES.md](./SKILL_EXAMPLES.md).
- Keep `SKILL.md` under 500 lines and aim for fewer than 5,000 tokens. Move
  useful detail to linked files when needed; see
  [Agent Skills best practices](https://agentskills.io/skill-creation/best-practices).

<!-- AI-generated documentation (not reviewed by a human) -->
## Workflow

1. **Define the contract.** Clarify the Skill's job and result, triggers,
   invocation, inputs, outputs, action limits, workflow, gates, hard stops, and
   completion check. Ask about unresolved decisions. Ground requirements in
   project sources or real task examples; do not invent domain rules.
   **Done when:** every required field is grounded or marked `Not applicable`.
2. **Load writing guidance.** Before drafting or revising, load
   `03.02-writing-for-agents` and read `SKILL-MECHANICS.md`. Apply its prose and
   invocation guidance; keep this Skill focused on lifecycle and validation.
   **Done when:** invocation mode and metadata requirements are clear.
3. **Scan existing Skills.** Read the current catalog across OpenCode's
   documented and configured discovery roots: project, ancestor, global,
   custom, and runtime compatibility roots. For each accessible root, use `glob` for
   `**/SKILL.md`, then read candidate paths and descriptions. Read only settings
   needed to locate roots; never expose secrets.
   **Done when:** IDs and descriptions are compared across accessible sources;
   IDs are compared exactly and case-sensitively. Record inaccessible roots; do
   not claim global uniqueness if the scan is partial.
4. **Resolve overlap and draft the description.** Distinguish complementary
   Skills from duplicate jobs; overlap with `03.02-writing-for-agents` is
   intentional. Choose model invocation only when an Agent must discover the
   Skill automatically or another Skill must invoke it; otherwise choose user
   invocation. Draft the description before choosing a new path or writing the
   body; for revisions, update it before the body.
   **Done when:** scope is nonredundant and the description fits its invocation
   mode.
5. **Choose placement.** Use `06.01-johnny-decimal` to choose the matching area
   and category, then the next free ID. Never renumber existing IDs. For a
   revision, preserve the current path unless a move is requested; a move
   changes the ID, so update references, including `ROUTING.md`. Compare IDs
   case-sensitively. A collision blocks work unless the user explicitly
   confirms an intentional override; record its source and precedence.
   **Done when:** the destination path and ID are unique or the override is
   confirmed.
6. **Write the Skill.** For a new Skill, copy `SKILL_TEMPLATE.md` to the chosen
   folder. For a revision, edit the existing `SKILL.md` in place and use the
   template as a completeness check. Fill every field and retain
   `Not applicable` fields for human cleanup. Use `SKILL_EXAMPLES.md` as
   guidance, not as project facts. Follow `AGENTS.md` review-marker rules; mark
   only new or changed blocks.
   **Done when:** description, frontmatter, and required sections agree.
7. **Set action limits.** State what the Skill may do, must ask about, and must
   not do. Verify needed enforcement in existing OpenCode permissions or
   policies; instructions alone do not enforce limits. Report missing
   enforcement, and do not edit configuration without separate approval.
   **Done when:** each limit is instructional or verified as enforced.
8. **Verify the draft.** Check the path-derived ID, collision or override,
   frontmatter, description, required fields, and direct supporting-file links.
   Confirm the Skill appears once in the repository-root `ROUTING.md` with the
   correct Skill ID, owning primary agents, brief purpose, and Invocation
   matching frontmatter; report any mismatch. Remove bracketed template prompts;
   retain `Not applicable` fields for human cleanup. Confirm the body is under
   500 lines and aim for fewer than 5,000 tokens. If no token counter is
   available, say the count was not measured.
   **Done when:** available checks pass and unrun checks are reported.
9. **Pass the human review gate.** Hand off the final verified draft. The human
   removes `Not applicable` fields, checks the contract and enforcement claims,
   then explicitly accepts or requests changes. The Agent cannot pass this
   gate. Follow `AGENTS.md` review-marker rules; never add the human review tag
   or clear markers yourself. The tag records review, not acceptance. Later
   edits reopen the gate and require relevant verification and review again.
   **Done when:** a human explicitly accepts the final revision.

<!-- AI-generated documentation (not reviewed by a human) -->
## Report

Report the Skill path and path-derived ID, scan limitations or intentional
override, `ROUTING.md` update and consistency status, verification results, and
human-review status. Do not claim checks that were not run.
