# OpenCode Agent Creation: Research Notes

**Status:** Source review complete. Agent-profile scenarios and natural-prompt
trials of the new Skill have not been run; these are separate validation gates.
**Access date:** 2026-12-12.

## Scope and method

This note supports a Skill for creating and revising OpenCode V2 agent
profiles—not `AGENTS.md` instruction files or general agent-system
architecture. OpenCode's own V2 documentation and published configuration
schema are authoritative for platform behavior. OpenAI and Anthropic guidance
is used only for transferable agent-design principles, not OpenCode facts.
No OpenCode implementation source was inspected; platform findings are limited
to the official docs, schema, and recorded local CLI observations.

## Findings from OpenCode sources

### Profile format and identity

- A Markdown agent combines YAML frontmatter with a body used as its system
  prompt. OpenCode also supports agent definitions inside JSONC configuration.
  The Markdown format therefore suits the copyable template, while JSONC
  changes should be treated as configuration edits. [O1]
- Markdown frontmatter accepts agent configuration fields and an optional
  `name` that overrides the path-derived ID. An `agents.<id>` configuration
  entry must use the same ID to merge with a file. [O1]
- The configuration schema defines agent entries and permission rules, but
  also retains deprecated V1 compatibility fields. Use current V2 agent docs
  for field choices; do not copy legacy fields into new profiles. [O1, O5]
- V2 modes are `primary`, `subagent`, and `all`. A new custom agent defaults
  to `primary` when `mode` is omitted. [O1]

### Model and permissions

- A model can be set as `provider/model` with an optional variant. A subagent
  uses its configured model or inherits the parent's session model; selecting
  a primary agent does not itself change the session's selected model. [O1]
- Permission rules match an action and resource and use `allow`, `ask`, or
  `deny`. Rules are ordered; the last matching permission rule wins. Global
  permissions are applied before agent-specific rules, which are appended.
  Policies can hard-deny an operation after permission checks. [O1, O2, O3]
- Every agent starts with a permissive base policy unless narrower rules
  apply. A custom subagent uses its own configured permissions, not a subset
  of its parent's. Omitted permissions must not be presented as read-only.
  [O1, O2]

### Discovery and inspection

- OpenCode documents project agent discovery through `.opencode/agents/` and
  a separate standard global location. The user's requested
  `~/.opencode/agents/` path is not identified in those docs as a global
  discovery root. Treat its discovery as a runtime fact to verify, not an
  assumption. [O1]
- The CLI provides `opencode debug agents` to list discovered agents and
  `opencode debug config` to inspect configuration sources. Run discovery
  checks from the target repository. [O4]
- Local observation on 2026-12-12: `opencode debug agents` listed this
  workspace's `manager` and `scribe` profiles when run in
  `/home/cody/.opencode`; those profiles were not listed when run in
  `/tmp/opencode`. This is evidence against assuming that
  `~/.opencode/agents/` is automatically shared with unrelated repositories.
  It does not establish behavior for every installation or configuration.

## Transferable provider guidance

- OpenAI's guide recommends explicit instructions and guardrails, baseline
  evaluation, and human intervention for high-risk actions or failure
  thresholds. These are provider-authored design recommendations, not
  OpenCode platform requirements. [P1]
- Anthropic's article recommends starting with the simplest adequate design,
  using agents where dynamic decisions are needed, testing agent behavior, and
  iterating from observed failures. Its notice says much of its tooling
  discussion has changed since 2024; only the general design principles are
  used here. [P2]

## Design decisions for this Skill

These are user-approved workflow choices, not claims made by the sources:

- Support Markdown agent files in any target repository and the user's
  requested home path. Never silently substitute a different location; verify
  discovery in each target repo.
- Require approval of the exact write path and a behavior-impact summary.
  Separately gate changes to mode, model, permissions, and JSONC configuration.
- Inspect effective permissions and never call omitted permissions read-only.
- Validate the loaded profile and effective access, then evaluate
  role- and risk-selected scenarios in the intended mode. Use no universal
  scenario count; report checks not run.
- Do not apply a fixed Skill trial count to agent profiles. The authoring
  Skill's own Skill-level tests are a separate question.

## Sources

| ID | Owner and source | Use | Access |
| --- | --- | --- | --- |
| O1 | OpenCode, [Agents](https://opencode.ai/docs/agents/) | Markdown/JSONC formats, modes, model selection, permissions, merging, and discovery | 2026-12-12 |
| O2 | OpenCode, [Permissions](https://opencode.ai/docs/permissions/) | Permission defaults, rule order, last-match behavior, and policy interaction | 2026-12-12 |
| O3 | OpenCode, [Policies](https://opencode.ai/docs/policies/) | Hard-deny behavior and policy precedence | 2026-12-12 |
| O4 | OpenCode, [CLI commands](https://opencode.ai/docs/cli/commands/) | `debug agents` and `debug config` inspection commands | 2026-12-12 |
| O5 | OpenCode, [configuration schema](https://opencode.ai/config.json) | Current V2 configuration field definitions | 2026-12-12 |
| P1 | OpenAI, [A practical guide to building AI agents](https://openai.com/business/guides-and-resources/a-practical-guide-to-building-ai-agents/) | Transferable instruction, evaluation, and oversight principles | 2026-12-12 |
| P2 | Anthropic, [Building effective agents](https://www.anthropic.com/research/building-effective-agents) (published 2024-12-19) | Simplicity, evaluation, and iteration; tooling details are dated | 2026-12-12 |
