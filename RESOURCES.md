# Managing AI Agents and Skills Resources

## Knowledge

- [OpenCode — Skills](https://opencode.ai/docs/skills/)
  Primary source for discovery paths, path-derived IDs, frontmatter, precedence, and skill permissions. Use for: any question about where a skill can live, what its ID is, or why it is/isn't advertised.
- [OpenCode — Agents](https://opencode.ai/docs/agents/)
  Primary source for agent modes, permissions, merging, models, and subagents. Use for: agent design decisions in this workspace.
- [OpenCode — Permissions](https://opencode.ai/docs/permissions/)
  Ordered allow/ask/deny rules. Use for: least-privilege design.
- [Anthropic — Skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)
  Conciseness, degrees of freedom, effective descriptions, progressive disclosure, eval-driven iteration. Use for: authoring-quality decisions.
- [Anthropic — Building effective agents](https://www.anthropic.com/research/building-effective-agents)
  Simplicity, transparency, agent–computer interface, workflows vs agents. Use for: architectural judgment.
- [Anthropic — Effective context engineering for AI agents](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents)
  Smallest high-signal token set; prompt altitude. Use for: why concise skills beat verbose ones.
- [Anthropic — Writing effective tools for AI agents](https://www.anthropic.com/research/writing-tools-for-agents)
  Tool consolidation, namespacing, high-signal returns. Use for: tool-design principles that transfer to skills.
- [OpenAI — A practical guide to building agents (PDF)](https://cdn.openai.com/business-guides-and-resources/a-practical-guide-to-building-agents.pdf)
  Single vs multi-agent, guardrails, human intervention. Use for: cross-vendor confirmation of architectural advice.
- [Anthropic — Equipping agents for the real world with Agent Skills](https://www.anthropic.com/research/equipping-agents-for-the-real-world-with-agent-skills)
  Research background on why skills work. Use for: conceptual grounding.

<!-- AI-generated documentation (not reviewed by a human) -->
## Trackers and workflow

- [The /setup-matt-pocock-skills Skill](https://www.aihero.dev/skills-setup-matt-pocock-skills)
  Primary source for the three setup decisions, four tracker options, files written, and the "it's working if" checklist. Use for: starting a tracker in a repo.
- [setup-matt-pocock-skills — local issue tracker template](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/setup-matt-pocock-skills/issue-tracker-local.md)
  Exact local-markdown conventions: `.scratch/<feature>/`, `spec.md`, one file per ticket, `Status:`, `Blocked by:`, wayfinding operations. Use for: local tracker layout.
- [to-tickets](https://www.aihero.dev/skills-to-tickets)
  Tracer-bullet tickets, blocking edges, local-markdown publishing. Use for: turning a plan into tickets.

## Wisdom (Communities)

- [OpenCode on GitHub](https://github.com/anomalyco/opencode)
  Issues and discussions are the highest-signal place for real config edge cases. Use for: "is this behavior a bug or intended?"
- [r/opencodeCLI](https://reddit.com/r/opencodeCLI)
  User reports and workarounds. Use for: how others structure real libraries. Treat as anecdote, not authority.

## Gaps

- No canonical industry guide to numbering/taxonomy schemes for a personal skill library. The `XX-XX / NN-name / NN.NN-skill` convention in this workspace is our own experiment — validate it against real usage.
