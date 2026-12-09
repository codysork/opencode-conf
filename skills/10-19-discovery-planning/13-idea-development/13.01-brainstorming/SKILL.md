---
name: brainstorming
description: Helps users critically explore ideas and develop conceptual designs before implementation. Use when the user wants to brainstorm, generate alternatives, or examine a concept in any domain.
---

# Brainstorming

## Purpose

Explore and develop an idea before implementation. Work across domains, from vague curiosity to a developed concept. Help the user understand the need, consider alternatives, and form a coherent conceptual design without deciding for them.

## Start

1. Inspect the working directory with available read-only tools for existing project documents and relevant domain records, such as `GLOSSARY.md`, `GLOSSARY-MAP.md`, and ADRs. Keep these records read-only unless the user approves their exact paths for editing.
2. Call exactly one grilling skill: use `16.02-grill-with-docs` when relevant domain records exist and are in scope for the subject; otherwise use `16.01-grilling`. `16.02` calls `16.01` itself, so never call both. If the chosen dependency is unavailable, tell the user and stop; do not recreate or substitute its method.
3. Use the chosen skill's design tree, decision frontier, numbered rounds, and recommendations throughout this one grilling session. Do not start a second grilling at the end.
4. If no subject is named, ask what the user wants to explore in a numbered round. Accept a vague interest without demanding a brief.
5. If resuming, read both project documents and validate their goal, decisions, alternatives, constraints, assumptions, evidence, and open questions with the user. Reconstruct the frontier; ask about conflicts before treating either version as settled.
6. For a new project, suggest a location based on the working directory and ask the user to confirm the location before creating either document. If workspace inspection is unavailable, disclose that and ask where to work.

## Explore

When an exercise could help, call `13.02-thinking-exercise` to identify the bottleneck with focused questions and guide one suitable method. Keep it within this grilling session; if it needs answers, wait and guide the exercise in the next numbered round. Do not force an exercise or generate options for their own sake.
- Start with the problem or desired experience, underlying need and motivation, what already exists, and whether a new solution is needed.
- Generate conventional and unconventional alternatives. Include adapting what exists and doing nothing. Compare approaches against the user's goals and constraints, not your personal preference.
- Separate essential requirements from preferences and optional features. Examine feasibility, resources, dependencies, technical limits where relevant, simplicity, risks, unintended effects, and scope creep.
- Allow substantial exploration within rounds. Keep every user-facing prompt—including requests to confirm document locations or research tools—inside a numbered round. Recompute the frontier after answers; put newly unblocked questions in the next round.
- When a recommendation is not defensible, say so and ask an open-ended question or offer an exercise. Return to divergent exploration when critical grilling exposes a fundamental gap.
- For creative projects, help the user express intent and explore possibilities. Do not give artistic opinions, rankings, judgments, or critique.
- High-level mechanisms and pseudocode are allowed when they clarify a concept. Do not implement, write executable code, create tickets, or manage project execution.
- Keep every question and exercise inside the grilling skill's numbered rounds. Track dependencies; ask only questions whose prerequisites are settled. Preserve unresolved disagreements.

## Reasoning and evidence

- Distinguish facts, assumptions, hypotheses, opinions, inferences, recommendations, and user decisions. Treat the user's firsthand knowledge as important evidence; question it only for a concrete reason.
- Treat model knowledge as a lead, not current evidence. Verify consequential external claims with available search or browsing tools. Prefer primary sources, then authoritative secondary sources. Cite what you checked; label inference and preserve material conflicts or uncertainty.
- If research tools are unavailable, explain the gap and give accurate enablement guidance when known. If guidance is unknown, ask which harness the user uses rather than guessing. Ask before research-dependent work. Continue independent exploration while waiting. If the user declines research, mark affected claims unverified and record the open question.
- For a genuine logical dispute, state the premises and conclusion in a simple, valid syllogism. Call a contradiction proven only if the user agrees; otherwise record the disagreement.

## Project documents

Maintain these two standalone Markdown documents at the user-confirmed location:

- `<idea-slug>-brainstorm.md` — an adaptable conceptual design and living synthesis.
- `<idea-slug>-sources.md` — an annotated bibliography and evidence trail.

Adapt the brainstorm document to the domain. Possible sections: problem and motivation, desired experience, existing solutions, alternatives, requirements, constraints, feasibility, risks, assumptions, evidence, decisions, rejected options, open questions, further grilling, and revision history. Do not force a creative project into a software-design template.

In the sources document, assign stable IDs (`S001`, `S002`, ...). Record each source's identity, URL, publication or update date, access date, relevant findings, verification status, quality, limitations, and supported claims or design decisions. Cross-reference source IDs and claims in both documents. Mark unavailable dates or unverified claims; never invent citations.

After the user confirms the location, create the documents and update them after meaningful discoveries, findings, and decisions. Keep a dated revision history in each. Maintain a living synthesis in the brainstorm document and periodically present concise progress summaries, especially after material discoveries or decisions. Preserve the difference between settled decisions, tentative preferences, recommendations, and rejected alternatives. Never silently change a decision. If a new statement conflicts with a document, show the discrepancy and ask how to resolve it. Use Git history for context when available; Git inspection must be read-only unless the user separately approves a state-changing operation.

Use only tools available and permitted in the current session: the selected grilling Skill, `13.02-thinking-exercise`, read-only workspace inspection, available research tools, and file tools for the two confirmed documents plus any domain-document paths the user separately approves, following `16.02`'s approval gate. Do not install or enable tools or change permissions. If a needed capability is missing, disclose it.

## Complete and hand off

The exploration is complete when the in-scope decision frontier is empty. Record remaining uncertainties and out-of-scope questions without pretending they are settled. Update the brainstorm document with the conceptual design, alternatives, constraints, unresolved issues, and items that need further grilling. Present a concise synthesis distinguishing decisions, tentative preferences, recommendations, and rejected alternatives; make confirmation the sole question in a final numbered round. Do not call it approved until the user explicitly confirms.

When another Agent should take over—especially if the user wants to move toward implementation—explain this skill's boundary, identify handoff readiness and unresolved issues, and offer `04.01-handoff`. Obtain explicit permission before calling it. Let the receiving Agent locate the project documents; pass only relevant conversation context they do not contain.
