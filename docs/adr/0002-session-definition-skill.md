<!-- AI-generated documentation (not reviewed by a human) -->
# ADR 0002: Session-Definition Skill

<!-- AI-generated documentation (not reviewed by a human) -->
- **Status:** Accepted
- **Date:** 2026-12-15
- **Amended:** 2026-12-16

## Context

<!-- AI-generated documentation (not reviewed by a human) -->
`the-fuck` and `what-in-the-actual-fuck` did not reliably recover off-track
behavior: both ran inside the session's existing framing, and
`what-in-the-actual-fuck` had the off-track agent author the evidence packet
sent to an independent subagent, which carried the wrong decision as a
premise. Mid-session agent switches also left earlier Planner identity active
after switching to an implementation agent.

## Decision

<!-- AI-generated documentation (not reviewed by a human) -->
- Add model-invoked skill `02.01-session-definition`, invocable by any primary
  agent except Planner at the start of a new session and on user-requested
  revisions.
- Store the user-approved definition at
  `/tmp/opencode/session-definition/<session-id>.md` with fixed sections, the
  latest revision authoritative, and a revision log; require explicit user
  approval before every create or revision.
- Give every primary agent except Planner an ordered `edit` `ask` rule for
  that path; write only with in-conversation approval and the tool prompt,
  not shell.
- Include a role-precedence rule: the active agent profile is the only source
  of current role identity; earlier assistant turns are historical work, not
  current identity.
- Point `the-fuck` at the session definition as the authoritative expectation
  and require it to re-read the active agent profile from its source; update
  `what-in-the-actual-fuck` so a fresh read-only subagent reads the definition,
  the calling agent's **Agent instructions** (active profile, AGENTS.md, loaded
  skills), and repository/work state directly from supplied paths and verbatim
  user messages, not the off-track agent's evidence packet, instruction
  summary, or conclusion.
- Add a short `AGENTS.md` session-start rule; Planner stops when no definition
  exists and subagents never create or change one.

## Consequences

<!-- AI-generated documentation (not reviewed by a human) -->
- Recovery checks have a user-approved source outside an off-track agent's
  narration, and agent switches re-anchor on the active profile and
  definition.
- Recovery re-reads source instructions independently, so stale context or an
  off-track instruction summary cannot replace the active profile or loaded
  skill text.
- The definition adds one temp file per session, a permission rule in five
  primary-agent profiles, and an approval step at session start. Model-invoked
  invocation is still a strong convention, not a hard hook; read-only after
  approval is instruction-level plus the tool prompt.
- Lost `/tmp` files require recreating the definition and trigger the
  missing-definition stop.

## Alternatives considered

<!-- AI-generated documentation (not reviewed by a human) -->
- **Definition in conversation text only:** rejected because compaction and
  agent narration can drop or distort it.
- **Definition in the repository:** rejected for repository churn and scope.
- **Mutable active-agent field:** rejected because every switch would need a
  rewrite that can go stale.
- **Forced hook or command:** deferred for complexity; remains the fallback if
  skipping is observed.
