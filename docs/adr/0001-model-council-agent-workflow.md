<!-- AI-generated documentation (not reviewed by a human) -->
# ADR 0001: Model-Council Agent Workflow

<!-- AI-generated documentation (not reviewed by a human) -->
**Status:** Accepted  
**Date:** 2026-12-15

## Context

<!-- AI-generated documentation (not reviewed by a human) -->
The OpenCode configuration used separate primary agents for coordination,
planning, documentation, tests, implementation, and review. That separation
protected change boundaries, but design decisions could still rely on one
model's view, and substantive review used one reviewer without a repeatable
specialist team. The source discussion proposed builder/verifier separation,
teams of parallel reviewers, disjoint-file lanes, model councils, and Best-of-N
variants.

## Decision

<!-- AI-generated documentation (not reviewed by a human) -->
- Keep **Manager** as the default primary agent for housekeeping, routing, and
  final verification. Manager routes substantive Builder handoffs and routed
  defects to **Reviewer**, then resumes final verification after fixes.
- Keep **Reviewer** as an independent primary agent. Reviewer owns the
  team-of-reviewers workflow, uses a model different from Builder's, and reports
  findings before edits. Reviewer never edits reviewed code, tests, specs, or
  documentation: approved fixes or refactors go to Builder, regression tests go
  to Tester, and specification or documentation changes go to Scribe. Reviewer
  owns the `human-review` packet workflow; Manager may also prepare
  `human-review` packets.
- Run the **team of reviewers** with fresh read-only `explore` subagents. Use
  Standards and Spec reviewers by default, add risk-based specialist lenses such
  as edge cases, security, simplicity, or UX when relevant, and use fresh
  reviewers to recheck only fixed findings and changed areas until clean or the
  user stops.
- Replace the built-in `plan` agent with **Planner**, a custom read-only primary
  design agent. Disable built-in `plan` in `opencode.jsonc`. Planner confirms
  council use with the user when alternatives satisfy the criteria, no check
  distinguishes them, and the choice affects structure or is costly to reverse.
- Run a **model council** on demand: `council-one`,
  `council-two`, and `council-three` produce independent proposals on distinct
  models; fresh blind judges score anonymized proposals; the user selects a
  proposal or invokes **Synthesizer** to merge them. Council output informs a
  plan; it does not authorize implementation.
- Keep **Scribe**, **Tester**, and **Builder** as primary agents with their
  existing authoring boundaries. Use disjoint-file lanes for parallel work.
- Defer Best-of-N; use one proposal per model until a concrete selection check
  justifies more candidates.

## Consequences

<!-- AI-generated documentation (not reviewed by a human) -->
- Review and design use fresh read-only contexts and role diversity, while
  write roles retain interactive approvals and TDD handoffs.
- Council and review work add sessions, cost, and latency. Council use is gated
  by explicit user confirmation, and rechecks are bounded to affected findings.
- The workflow still depends on the user switching primary agents and confirming
  models. Selecting a primary agent does not change the session model.
- Model availability, allowance, and privacy settings come from OpenCode Go.
  DeepSeek requires Global region settings, and GPT-6 Luna and Claude Haiku 5.5
  have provider retention terms. See
  [OpenCode Go model research](../research/opencode-go-models.md).

## Alternatives considered

<!-- AI-generated documentation (not reviewed by a human) -->
- **Manager runs the reviewer team:** rejected for now because independent
  verification stays clearer when Reviewer owns findings and leads the
  human-review workflow, while Manager owns routing and final integration
  verification and may also prepare human-review packets.
- **A fixed four-reviewer team or dedicated reviewer profiles:** rejected
  because the review lenses are risk-based and existing read-only `explore`
  subagents cover them without extra profiles.
- **Best-of-N:** deferred because it multiplies cost and needs a clear selection
  criterion. The council addresses design uncertainty differently: independent
  proposals on distinct models, judged against stated criteria.
