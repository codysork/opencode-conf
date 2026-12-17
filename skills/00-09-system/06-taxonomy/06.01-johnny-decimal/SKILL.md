---
name: johnny-decimal
description: Organizes folders and files with Johnny Decimal areas, categories, and AC.ID item names. Use when picking a slot for a new item, merging categories, or renaming a numbered directory.
---

# Johnny Decimal Organization

Use AC.ID notation: an **area** is two digits plus a range (`10-19`), a **category** is `11`, an **ID** is `11.01`. The numbers are shorthand for finding things, not maths.

## Structure

```
10-19-area-name/          area: up to ten categories
├── 11-category-name/     category: up to 99 IDs
│   ├── 11.01-item-name/  ID: one thing
│   └── 11.02-item-name/
└── 12-category-name/
```

<!-- AI-generated documentation (not reviewed by a human) -->
- Areas step by ten: `00-09` for system/meta, then `10-19`, `20-29`, and so on.
- Each Area may use its first number (`00`, `10`, `20`, ...) for a meta Category;
  other Category numbers start at the area's tens digit plus one (`11`, `12`, ...).
- IDs start at `.01` and increment by `.01`. Keep them stable once assigned.
- Directory names are `<number>-<kebab-case-name>`. The number carries order; the name carries meaning.

## Rules

- One thing per ID. If two items share a purpose, merge them into one category rather than inventing an area.
- Never renumber to close a gap. Gaps are cheaper than broken references.
- Moving an item between categories changes its ID; update every reference when you do.
- Archive experiments in a dedicated area such as `90-99` rather than mixing them into active ones.
- Keep a short index (JDex) when the system grows: area, category, and ID names in one place.

## In this skills library

- Area: `XX-XX-name`, for example `00-09-system` or `10-19-discovery-planning`.
- Category: `NN-name` under an area, for example `11-spec-authoring`.
- ID: `NN.NN-slug`, a directory containing `SKILL.md`.
- Skill IDs are path-derived, so renaming a directory changes the ID OpenCode advertises.

## Workflow

<!-- AI-generated documentation (not reviewed by a human) -->
1. Choose the area by topic. If none fits, propose a new area instead of forcing the item into one.
2. Pick the next free category in that area, use its meta Category (`00`, `10`,
   ...) for area-wide meta items, or reuse one whose topic already matches.
3. Assign the next free ID in the category, starting at `.01`.
4. Name directories `<number>-<kebab-name>`; keep supporting files beside `SKILL.md`.
5. Check IDs are unique and update cross-references before reporting the move.

Reference: [Johnny.Decimal core concepts](https://johnnydecimal.com/10-19-concepts/11-core/11.01).
