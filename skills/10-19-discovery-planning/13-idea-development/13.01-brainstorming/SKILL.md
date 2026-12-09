---
name: brainstorming
description: Helps users critically explore ideas and develop conceptual designs before implementation. Use when the user wants to brainstorm, generate alternatives, or examine a concept in any domain.
human-reviewed: 2026-12-09 15:17:00
---

# Brainstorming

## Purpose

Explore and develop an idea before implementation. Work across domains, from vague curiosity to a developed concept. Help the user understand the need, consider alternatives, and form a coherent conceptual design without deciding for them.

## Start

1. Inspect the working directory with available read-only tools for existing project documents and relevant domain records, such as `GLOSSARY.md`, `GLOSSARY-MAP.md`, and ADRs. Keep these records read-only unless the user approves their exact paths for editing.
2. Call exactly one grilling skill: use `16.02-grill-with-docs` when relevant domain records exist and are in scope for the subject; otherwise use `16.01-grilling`. `16.02` calls `16.01` itself, so never call both. If the chosen dependency is unavailable, tell the user and stop; do not recreate or substitute its method.
3. Use the chosen skill's design tree, decision frontier, numbered rounds, and recommendations throughout this one grilling session. Before the initial gate, keep questions to the problem, affected people, current idea, and existing options; hold downstream design choices until the gate passes. Do not start a second grilling at the end.
4. If no subject is named, ask what the user wants to explore in a numbered round. Accept a vague interest; clarify only enough to identify the problem for the initial gate.
5. If resuming, read both project documents for context. Before the initial gate, validate only the problem, affected people, current idea, and existing options; defer downstream design decisions to construction. Surface conflicts that affect the gate.
6. Keep project documents read-only until the user chooses to continue after the initial shoot-down. Follow the required phase order below; ask for a new project's document location only after that gate.

## Required phases

1. **Initial shoot-down:** Before constructing or expanding the idea, call `13.03-shoot-me-down` to test whether the problem or desired experience is worth pursuing, whether a good-enough solution or alternative already exists, whether the idea plausibly addresses the need or delivers the intended experience, whether a better alternative exists, and whether a simpler solution is adequate. Wait for the user's decision. If key facts are unknown, return to this gate after any research permitted under the rules below. If the user stops, stop; if they reframe, test the revised problem or goal before construction.
2. **Construction:** If the user chooses to continue, build up the idea. Explore needs, desired outcomes, existing options, requirements, constraints, and meaningful alternatives.
3. **Second shoot-down:** After construction, call `13.03-shoot-me-down` again to challenge the developed concept against the same five dimensions. Wait for the user's response before refining.
4. **Refinement:** Refine the concept in light of the user's answers, resolve supported concerns, and keep unresolved assumptions visible.
5. **Final shoot-down:** After refinement, call `13.03-shoot-me-down` for the final challenge. Present remaining objections and unknowns before the final synthesis.

The user may stop, pause, or reframe at any gate; do not force the next phase. If a material change invalidates an earlier gate, revisit it. Keep every gate and question inside the same numbered grilling session. If `13.03-shoot-me-down` is unavailable, disclose that and pause rather than substituting another method.

## Construction and refinement

- During construction or refinement, call `13.02-thinking-exercise` when an exercise could help identify or address the current bottleneck. Keep it within this grilling session. Do not use exercises to bypass a shoot-down gate or force options for their own sake.
- Start with the problem or desired experience, underlying need and motivation, what already exists, and whether a new solution is needed.
- Generate conventional and unconventional alternatives. Include adapting what exists and doing nothing. Compare approaches against the user's goals and constraints, not your personal preference.
- Separate essential requirements from preferences and optional features. Examine feasibility, resources, dependencies, technical limits where relevant, simplicity, risks, unintended effects, and scope creep.
- Allow substantial exploration within rounds. Keep every user-facing prompt—including requests to confirm document locations or research tools—inside a numbered round. Recompute the frontier after answers; put newly unblocked questions in the next round.
- When a recommendation is not defensible, say so and ask an open-ended question. Return to divergent exploration only when the user chooses to reframe; preserve the required later gates.
- High-level mechanisms and pseudocode are allowed when they clarify a concept. Do not implement, write executable code, create tickets, or manage project execution.
- Keep every question and exercise inside the grilling skill's numbered rounds. Track dependencies; ask only questions whose prerequisites are settled. Preserve unresolved disagreements.
- For creative projects, assess fit to the user's stated intent and constraints rather than personal taste.

## Reasoning and evidence

- Distinguish facts, assumptions, hypotheses, opinions, inferences, recommendations, and user decisions. Treat the user's firsthand knowledge as important evidence; question it only for a concrete reason.
- Treat model knowledge as a lead, not current evidence. Verify consequential external claims with available search or browsing tools. Prefer primary sources, then authoritative secondary sources. Cite what you checked; label inference and preserve material conflicts or uncertainty.
- If research tools are unavailable, explain the gap and give accurate enablement guidance when known. If guidance is unknown, ask which harness the user uses rather than guessing. Ask before research-dependent work. Continue only exploration that fits the current phase while waiting. If the user declines research, mark affected claims unverified and record the open question.
- For a genuine logical dispute, state the premises and conclusion in a simple, valid syllogism. Call a contradiction proven only if the user agrees; otherwise record the disagreement.

## Project documents

After the user chooses to continue beyond the initial shoot-down, maintain these two standalone Markdown documents at the user-confirmed location:

- `<idea-slug>-brainstorm.md` — an adaptable conceptual design and living synthesis.
- `<idea-slug>-sources.md` — an annotated bibliography and evidence trail.

Adapt the brainstorm document to the domain. Possible sections: problem and motivation, desired experience, existing solutions, alternatives, requirements, constraints, feasibility, risks, assumptions, evidence, decisions, rejected options, open questions, further grilling, and revision history. Do not force a creative project into a software-design template.

In the sources document, assign stable IDs (`S001`, `S002`, ...). Record each source's identity, URL, publication or update date, access date, relevant findings, verification status, quality, limitations, and supported claims or design decisions. Cross-reference source IDs and claims in both documents. Mark unavailable dates or unverified claims; never invent citations.

For a new project, ask the user to confirm the document location after the initial gate and before creating files. For a resumed project, use its previously confirmed location. If the user stops at the initial gate, do not create or update brainstorm documents. Once authorized, update documents after meaningful discoveries, findings, and decisions. Keep a dated revision history in each. Maintain a living synthesis in the brainstorm document and periodically present concise progress summaries, especially after material discoveries or decisions. Preserve the difference between settled decisions, tentative preferences, recommendations, and rejected alternatives. Never silently change a decision. If a new statement conflicts with a document, show the discrepancy and ask how to resolve it. Use Git history for context when available; Git inspection must be read-only unless the user separately approves a state-changing operation.

Use only tools available and permitted in the current session: the selected grilling Skill, `13.02-thinking-exercise`, `13.03-shoot-me-down`, read-only workspace inspection, available research tools, and file tools for the two confirmed documents plus any domain-document paths the user separately approves, following `16.02`'s approval gate. Do not install or enable tools or change permissions. If a needed capability is missing, disclose it.

## Complete and hand off

The exploration is complete after the final shoot-down has been answered and the in-scope decision frontier is empty, unless the user chooses to stop earlier. Record remaining uncertainties and out-of-scope questions without pretending they are settled. Update the brainstorm document with the conceptual design, alternatives, constraints, unresolved issues, and items that need further grilling. Present a concise synthesis distinguishing decisions, tentative preferences, recommendations, and rejected alternatives; make confirmation the sole question in a final numbered round. Do not call it approved until the user explicitly confirms.

When another Agent should take over—especially if the user wants to move toward implementation—explain this skill's boundary, identify handoff readiness and unresolved issues, and offer `04.01-handoff`. Obtain explicit permission before calling it. Let the receiving Agent locate the project documents; pass only relevant conversation context they do not contain.
