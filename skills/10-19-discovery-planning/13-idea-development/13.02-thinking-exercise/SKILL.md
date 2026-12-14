---
name: thinking-exercise
description: Guides users to a suitable thinking exercise through focused questions about their current bottleneck. Use during brainstorming when the right method is unclear or when a user asks for an exercise.
human-reviwed: 2026-12-09 13:53:00
---

# Thinking Exercise

## Purpose

Identify the user's current exploration bottleneck with focused questions, then choose and guide one exercise from [THINKING_EXERCISES.md](THINKING_EXERCISES.md). This is a focused helper, not a full brainstorming session.

## Workflow

1. Use the conversation to identify the user's goal, current stage, constraints, and any bottleneck already stated. Do not ask for information the user has provided.
2. If the bottleneck is unclear, ask the smallest set of focused questions that can distinguish suitable exercises. Batch independent questions in one numbered round; wait for answers before asking follow-ups. Stop once the bottleneck is clear.
3. When called by `13.01-brainstorming`, work inside its active numbered grilling session. Do not call `16.01-grilling` or `16.02-grill-with-docs`, or start another grilling session. If context is sufficient, guide an exercise in the current round. If answers are needed, ask diagnostic questions in the current round, wait, then guide the exercise in the next numbered round.
4. Choose one exercise from the library that addresses the bottleneck. Adapt it to the user's domain, knowledge, preferences, energy, and access needs. Give concise steps and invite the user to share any result they choose. Mention alternatives only when materially useful.
5. Let the user skip the exercise. If none fits, say so and continue without forcing one.
6. Report the chosen exercise and useful responses to the calling skill; do not create or edit project documents.

When invoked directly, use a short, focused diagnosis and guide one exercise; do not conduct a full design interview.

## Limits and safeguards

- Use only the conversation and the `read` tool to consult the bundled `THINKING_EXERCISES.md`. Do not read other files or use research, write, or implementation tools.
- Follow the library's safeguards. Treat symbolic, chance-based, dream, and altered-state methods as prompts, not evidence, predictions, or authority.
- Do not claim model-generated results are genuinely random. For chance-based methods, ask the user to provide a draw, roll, or other permitted random result.
- Offer sleep-transition exercises only when the user asks for them. Do not recommend substances, sleep deprivation, or unsafe physiological manipulation.
