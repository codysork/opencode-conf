# Mission: OpenCode configuration for making software

## Purpose

This repository is our global OpenCode configuration for making software. It defines the agents, skills, instructions, and permissions used across projects.

The existing `lessons/` and `learning-records/` content is retained as reference material.

## Why

A small, predictable set of agents is easier to understand and maintain than a large set of overlapping specialists.

## Agent model

The setup stays minimal:

- **Manager** — housekeeping, debugging, documentation, quality gates, and final verification. Entry point of the loop.
- **Plan** — designs changes.
- **Build** — implements changes.
- **Meta** — changes OpenCode configuration: `AGENTS.md` files and `.opencode/` files.

The working loop is **Manager → Plan → Build → Manager**: Manager finds and scopes work, Plan designs, Build implements, and Manager verifies and closes the loop. Handoffs are human-switched.

## Success looks like

- A session starts in Manager, moves through Plan and Build when needed, and returns to Manager for verification.
- Manager can sweep a repository and report its health without being told what to check.
- Each agent has one clear job; no two agents compete for the same work.

## Boundaries

- Manager does not plan features, implement new behavior, or change OpenCode configuration.
- Plan does not implement.
- Build does not plan or perform final verification.
- Meta only changes OpenCode configuration.
- Manager asks before edits and shell commands; destructive Git actions stay denied.
