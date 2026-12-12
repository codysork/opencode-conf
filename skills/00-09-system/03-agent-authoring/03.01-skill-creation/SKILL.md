---
name: skill-creation
description: >-
  Guides OpenCode Skill creation and review. Use when creating a Skill or
  revising its scope, triggers, invocation, placement, tests, or review.
---

# Skill Creation

Create one coherent, discoverable, bounded, and testable OpenCode Skill. This
Skill owns the creation lifecycle; [writing-for-agents](../03.02-writing-for-agents/SKILL.md)
owns writing mechanics. Their overlap is intentional.

## Rules

- Give each Skill one coherent job. Split unrelated jobs or workflows.
- Every Skill defines its job, triggers, invocation, inputs, outputs, action
  limits, ordered workflow, gates, hard stops, and observable completion check.
- This library uses path-derived IDs such as `NN.NN-name`. Frontmatter `name`
  is the display label, not the ID. See [OpenCode Skills docs](https://opencode.ai/docs/skills/).
- For model-invoked Skills, use the description as the discovery pointer:
  write a third-person statement of the work and trigger branches. Add
  exclusion cues only when they improve discovery. For user-invoked Skills,
  set `disable-model-invocation: true` and use a human-facing summary without
  trigger lists. Follow
  [SKILL-MECHANICS.md](../03.02-writing-for-agents/SKILL-MECHANICS.md).
- Skill text guides behavior; it does not enforce tool limits. Verify needed
  boundaries against OpenCode [permissions and policies](https://opencode.ai/docs/permissions/).
  Treat any permission or policy edit as a separate behavior-affecting change:
  explain its effects and get separate approval before editing.
- Keep supporting files beside `SKILL.md`, link each directly, and avoid
  nested reference chains. Use [SKILL_TEMPLATE.md](./SKILL_TEMPLATE.md) and
  [SKILL_EXAMPLES.md](./SKILL_EXAMPLES.md).
- Keep `SKILL.md` under 500 lines and aim for fewer than 5,000 tokens. Move
  useful detail to linked files when needed; see
  [Agent Skills best practices](https://agentskills.io/skill-creation/best-practices).

## Workflow

1. **Define the contract.** Clarify the Skill's job and result, trigger
   boundaries, invocation, inputs, outputs, action limits, workflow, gates,
   hard stops, and completion check. Ask about unresolved decisions. Use
   project sources or real task examples; do not invent domain rules.
   **Done when:** each required field has a grounded answer or is marked
   `Not applicable`.
2. **Load writing guidance.** Load `03.02-writing-for-agents` and read its
   `SKILL-MECHANICS.md` before drafting or revising. Use it for prose and
   invocation mechanics; keep this Skill focused on lifecycle and validation.
   **Done when:** the invocation mode and its metadata requirements are clear.
3. **Scan existing Skills.** Read the current Skill catalog. Use OpenCode's
   current documented and configured discovery roots: project and ancestor
   roots, global roots, custom roots, and compatibility roots searched by the
   runtime. For each accessible root, use `glob` for `**/SKILL.md`, then read
   candidate paths and descriptions. Read only settings needed to locate Skill
   roots; never expose secrets.
   **Done when:** IDs and descriptions have been compared across accessible
   sources. Compare IDs exactly and case-sensitively. Record inaccessible
   roots; do not claim global uniqueness if the scan is partial.
4. **Resolve overlap and draft the description.** Distinguish complementary
   Skills from duplicate jobs; the overlap with `03.02-writing-for-agents` is
   intentional. Choose model invocation only when an Agent must discover the
   Skill automatically or another Skill must invoke it; otherwise choose user
   invocation. Draft the description before choosing a new path or writing the
   body. For revisions, update the description before the body.
   **Done when:** the scope is not redundant and the description fits the
   invocation mode.
5. **Choose placement.** Use `06.01-johnny-decimal` to choose the matching
   area and category, then the next free ID. Never renumber existing IDs.
   For a revision, preserve the current path unless a move is requested; a
   move changes the ID, so update references. Compare IDs case-sensitively.
   Treat a collision as a blocker unless the user explicitly confirms an
   intentional override; record its source and precedence.
   **Done when:** the destination path and ID are unique or the override is
   confirmed.
6. **Write the Skill.** For a new Skill, copy `SKILL_TEMPLATE.md` to the
   chosen folder. For a revision, edit the existing `SKILL.md` in place and
   use the template as a completeness check. Fill every field and keep
   `Not applicable` fields for the human reviewer to remove. Use
   `SKILL_EXAMPLES.md` as guidance, not as project facts. Follow `AGENTS.md`
   review-marker rules; mark only new or changed blocks.
   **Done when:** the description, frontmatter, and required sections agree.
7. **Set action limits.** State what the Skill may do, must ask about, and
   must not do. If a limit needs enforcement, verify the existing OpenCode
   permissions or policies. Do not claim text instructions enforce it. If
   enforcement is missing, report that; do not edit configuration without
   separate approval.
   **Done when:** every limit is labeled as instruction or verified
   enforcement.
8. **Test real tasks.** Test each Skill on three real tasks. For a
   model-invoked Skill, use natural prompts and check activation and
   behavior; include a real near-miss when available. For a user-invoked Skill,
   invoke it directly and check behavior; do not expect automatic activation.
   Record each outcome. Never invent tasks or results. If tasks are
   unavailable, report `Testing pending`; the Skill is not ready.
   If a model-invoked Skill has high-cost trigger errors, optionally test
   about 20 realistic positive and near-miss prompts across repeated runs.
   When a Skill is ignored or misapplied, revise its description or rule
   prominence, then rerun affected tests.
   **Done when:** the three outcomes and any near-miss outcome are recorded,
   or testing is explicitly pending.
9. **Verify the draft.** Check the path-derived ID, collision or override,
   frontmatter, description, required fields, and direct supporting-file
   links. Remove bracketed template prompts and preserve `Not applicable`
   fields for human cleanup. Confirm the body is under 500 lines; aim for
   fewer than 5,000 tokens. If no token counter is available, say the token
   count was not measured.
   **Done when:** each available check passes and every unrun check is
   reported.
10. **Pass the human review gate.** Hand off the final tested draft. The
    human removes `Not applicable` fields, checks the contract, test outcomes,
    and any enforcement claims, then explicitly accepts or requests changes.
    The Agent cannot pass this gate. Follow `AGENTS.md` review-marker rules;
    never add the human review tag or clear markers yourself. The tag records
    review, not acceptance. Any later edit reopens the gate and requires
    relevant tests and review again.
    **Done when:** a human explicitly accepts the final revision.

## Report

Report the Skill path and path-derived ID, scan limitations or intentional
override, test outcomes, verification results, and human-review status. Do not
claim checks or tests that were not run.
