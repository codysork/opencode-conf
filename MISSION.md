# Mission: OpenCode configuration for making software

## Purpose

This repository is our global OpenCode configuration for making software. It defines the agents, skills, instructions, and permissions used across projects.

The existing `lessons/` and `learning-records/` content is retained as reference material.

## Why

A small, predictable set of agents is easier to understand and maintain than a large set of overlapping specialists.

## Agent model

The setup stays minimal:

<!-- AI-generated documentation (not reviewed by a human) -->
- **Manager** — housekeeping, debugging, documentation, quality gates, and final verification. Entry point of the loop.
- **Plan** — shapes changes and resolves design questions.
- **Builder** — global primary agent; implements application code from a ready handoff and runs documented checks.
- **Reviewer** — global primary agent; reviews substantive Builder work and may fix approved defects or refactor application code.
- **Scribe** — handles standalone specifications and documentation, source comments/docstrings, and approved `AGENTS.md` and OpenCode configuration changes.

<!-- AI-generated documentation (not reviewed by a human) -->
The implementation loop is **Manager → Plan → Builder → Reviewer → Manager**
for work that needs design and substantive review. Plan is optional for a
ready, well-scoped change; Manager may skip Reviewer for trivial or no-code
work. Scribe handles specifications and documentation as a separate stage.

<!-- AI-generated documentation (not reviewed by a human) -->
Builder and Reviewer profiles live at `~/.config/opencode/agents/`. Verify
discovery in each target project with `opencode debug agents`. Manager remains
the configured default; built-in Build must stay enabled until Manager
discovery is confirmed wherever that default is expected. Test, specification,
and standalone documentation edits remain outside Builder and Reviewer scope.

## Success looks like

<!-- AI-generated documentation (not reviewed by a human) -->
- A session starts in Manager, uses Plan when decisions are needed, moves through Builder and Reviewer for substantive implementation, and returns to Manager.
- Manager can sweep a repository and report its health without being told what to check.
- Each agent has one clear job; no two agents compete for the same work.

## Boundaries

<!-- AI-generated documentation (not reviewed by a human) -->
- Manager does not plan features, implement new behavior, or edit `AGENTS.md` or OpenCode configuration.
- Plan does not implement.
- Builder implements application code, but does not edit tests, specs, or docs.
- Reviewer reviews first; approved fixes and refactors are limited to application code.
- Scribe may change OpenCode behavior only with per-file approval and an impact review; application-code behavior remains out of scope.
- Manager asks before edits and shell commands; destructive Git actions stay denied.
