<!-- AI-generated documentation (not reviewed by a human) -->
# ADR 0003: Spec Field Order

<!-- AI-generated documentation (not reviewed by a human) -->
**Status:** Accepted
**Date:** 2026-12-16

## Context

<!-- AI-generated documentation (not reviewed by a human) -->
The spec skills ordered fields in the bundled schemas by logical reading order.
The glossary orders terms by dependency depth, then alphabetically, and spec
items should follow the same principle inside requirement and acceptance items.

## Decision

<!-- AI-generated documentation (not reviewed by a human) -->
- Order fields inside requirement and acceptance items by dependency depth
  (shallowest first), then alphabetically: requirements use `id, when, then`
  (YAML) and `id, priority, statement, acceptanceCriteria` (JSON); acceptance
  items use `given, id, when, then`.
- Sort `requirements` and acceptance arrays by `id`.
- Leave top-level field order as the schema declares.
- Mirror the order in both bundled schemas' `properties`, `required`, and
  `$defs` lists, and enforce it on instances with `check_spec_order.sh` beside
  each skill.

## Consequences

<!-- AI-generated documentation (not reviewed by a human) -->
- New specs follow a mechanical, predictable order.
- Existing specs with the old acceptance order need reordering; none exist in
  this repository today.
- Pure alphabetical order would put `then` before `when`; logical order with
  `id` first would break the same-depth alphabetical rule.
