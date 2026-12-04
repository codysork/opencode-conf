<!-- AI-generated documentation (not reviewed by a human) -->
# Lesson B02: Start using a tracker

- Topic: B — Agentic workflows
- Win: Set up a local-markdown tracker in this repo and publish one ticket file.
- Why now: `/to-tickets` is blocked on tracker config; B01 covered choosing a simple workflow; this unblocks publishing the retro tickets.
- Knowledge:
  - A tracker is per-repo config; the skills read `docs/agents/issue-tracker.md`, not a hardcoded GitHub assumption.
  - Setup makes three decisions: issue tracker, triage labels (only if `triage` is installed), and domain docs.
  - Local markdown uses `.scratch/<feature>/`, `spec.md`, one ticket file per issue, and `Status:` / `Blocked by:` lines.
- Practice: Real-world task — run `/setup-matt-pocock-skills` (or copy the local and domain templates), add the `## Agent skills` block, create one demo ticket, and confirm `/to-tickets` publishes one file per ticket.
- Primary source: https://www.aihero.dev/skills-setup-matt-pocock-skills
- Reference doc: None; HTML lesson.
- Links: Previous B01; no next lesson.
- Evidence of learning: The user can name the two required config files and show one ticket under `.scratch/`.
