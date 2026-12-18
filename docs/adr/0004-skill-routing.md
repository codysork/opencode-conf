<!-- AI-generated documentation (not reviewed by a human) -->
# Skill routing in ROUTING.md

<!-- AI-generated documentation (not reviewed by a human) -->
Skill-to-agent ownership was hard-coded in `skill-router`, and several
file-writing skills were routed to Planner. We moved ownership into the
repository-root `ROUTING.md`, a single source of truth that lists each skill's
owning primary agents, invocation reach, and purpose; `SKILL.md` frontmatter
remains authoritative for invocation reach, and `skill-router` validates the
table against the skill inventory and reports mismatches.

<!-- AI-generated documentation (not reviewed by a human) -->
## Considered options

- Keep the embedded tables in `skill-router`: rejected because ownership and
  invocation reach drift from skill files and are not explicit at the
  repository root.
- Make `ROUTING.md` a per-repository convention like `WORKFLOW.md`: rejected
  because routing depends on this OpenCode configuration's agents, not on each
  target project.

<!-- AI-generated documentation (not reviewed by a human) -->
## Consequences

- Planner stays read-only for project files; Scribe records planning generated
  by Planner and owns other document-writing skills.
- Adding, renaming, or deprecating a skill requires updating `ROUTING.md`
  through `skill-creation`; `skill-router` stops on inventory mismatches
  instead of guessing owners.
- Manager may load only skills listing Manager and routes other agents' skills
  by handoff, user switch, or subagent Worker.
