---
name: clean-refactor
description: Refactor existing code toward clean code principles while preserving behavior. Use for cleanup, simplification, or reducing duplication and unnecessary complexity.
---

# Clean, Readable Refactoring

Improve the code’s clarity without changing its externally observable behavior.
Prefer the project’s established conventions over personal style preferences.

## Harness: Establish a Safe Baseline

1. Read project instructions and inspect the target code, its callers, relevant
   tests, and nearby examples of local style.
2. Check the working tree and relevant diffs. Preserve existing user changes.
3. Identify the behavior, interfaces, error handling, and side effects that the
   refactor must preserve.
4. If behavior or scope is materially unclear, ask a focused question. Otherwise
   state the assumption and propose a brief plan.
5. Before running commands or editing files, follow the selected agent’s
   permission and approval requirements.

## Apply Clean Code Principles

Before refactoring, read [CLEAN-CODE.md](CLEAN-CODE.md). Check the final diff
against all ten groups there. Treat the principles as context-sensitive
heuristics: project conventions, language idioms, behavior preservation, and
the requested scope take precedence.

1. General Rules
2. Design Rules
3. Understandability Tips
4. Names Rules
5. Functions Rules
6. Comments Rules
7. Source Code Structure
8. Objects and Data Structures
9. Tests
10. Code Smells

- Do not introduce an abstraction unless it makes the design easier to
  understand or change.
- Address only the requested area; avoid unrelated cleanup or scope expansion.

## Preserve Behavior

- Do not intentionally change public interfaces, outputs, data formats, ordering,
  error behavior, or side effects.
- Do not weaken, delete, or skip tests to make a refactor pass.
- If existing tests do not cover behavior at risk, identify the gap. Add or
  update tests only when requested and permitted by the active agent.
- Make small, reviewable changes so behavior regressions are easier to detect.

## Verify and Review

1. Run the narrowest relevant checks before and after the change, subject to
   available tools and approval requirements.
2. Review the final diff for unintended behavior changes, unrelated edits,
   needless abstractions, and comments that no longer match the code.
   - Check every group in [CLEAN-CODE.md](CLEAN-CODE.md). State that all ten
     groups were checked; report only deviations and their reasons.
3. Report what changed, what behavior was intended to remain unchanged, and
   which checks actually ran. State clearly when verification was unavailable.

Do not claim a refactor is behavior-preserving beyond what the inspected code and
verification support.

