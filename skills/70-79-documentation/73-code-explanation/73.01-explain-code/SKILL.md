---
name: explain-code
description: Explains how existing code works and why, using evidence from the repository. Use when asked to explain, walk through, or trace what a file, function, module, or flow does, how it fits together, or why it behaves as it does.
---

<!-- AI-generated documentation (not reviewed by a human) -->
# Explain Code

Explain the code that is actually there, not the code you expect from its names.

## Workflow

1. **Bound the question.** Identify the file, symbol, or flow to explain. If the target is vague, inspect the repository, choose a boundary, and state it.
2. **Gather evidence.** Read the target code, its callers, types, tests, configuration, and nearby documentation. Follow the path from entry point to effect. Do not infer behavior from names alone.
3. **Explain in layers.**
   - One paragraph: its purpose and role in the system.
   - Main flow: the path through the code, data moving between steps, and where effects happen.
   - Details: only the non-obvious constraints, edge cases, and decisions the question needs.
4. **Explain line by line when that depth helps.** Walk the relevant lines in order: quote each line, state its effect, and connect it to the main flow. Group obvious or repetitive lines instead of narrating every one.
5. **Ground every factual claim** in `path:line`. Mark inferences as inferences and say what would confirm them.
6. **Surface conflict.** If code, docs, tests, and comments disagree, report the disagreement instead of choosing one silently.
7. **Close.** Give a short recap and offer one useful next step: trace a specific input, inspect a dependency, or write the explanation down.

## Boundaries

- Read-only by default: do not edit code, tests, docs, or comments unless the user asks for a change.
- Do not run code or shell commands without approval.
- Do not paste whole files or narrate obvious lines. Explain structure, intent, and consequences. When line-by-line detail is requested, cover the relevant lines, not the whole file.
- If the request is too large for the requested depth, propose a boundary and ask which part matters.

## Follow-ups

- Persist the explanation as documentation: use `71.01-code-docs`.
- Change the code while preserving behavior: use `31.01-clean-refactor`.
- Learn the underlying concept over several sessions: use `72.01-teach`.
