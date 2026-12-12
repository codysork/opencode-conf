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
- **Plan** — designs changes.
- **Build** — implements changes.
- **Scribe** — handles standalone specifications and documentation, source comments/docstrings, and approved `AGENTS.md` and OpenCode configuration changes.

<!-- AI-generated documentation (not reviewed by a human) -->
The working loop remains **Manager → Plan → Build → Manager**: Manager finds
and scopes work, Plan designs, Build implements, and Manager verifies and
closes the loop. Scribe is a separate primary agent, selected only by
deliberate user choice; Manager tells the user to switch rather than launching
Scribe.

## Success looks like

- A session starts in Manager, moves through Plan and Build when needed, and returns to Manager for verification.
- Manager can sweep a repository and report its health without being told what to check.
- Each agent has one clear job; no two agents compete for the same work.

## Boundaries

<!-- AI-generated documentation (not reviewed by a human) -->
- Manager does not plan features, implement new behavior, or edit `AGENTS.md` or OpenCode configuration.
- Plan does not implement.
- Build does not plan or perform final verification.
- Scribe may change OpenCode behavior only with per-file approval and an impact review; application-code behavior remains out of scope.
- Manager asks before edits and shell commands; destructive Git actions stay denied.
