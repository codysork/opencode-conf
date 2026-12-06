---
name: skill-creation
description: Creates and rewrites OpenCode skills with concise, discoverable instructions. Use when adding a skill, sharpening a description, or tightening an existing SKILL.md.
---

# Skill Creation

Produce skills that are discovered reliably and cost little to load.

## Rules

- Description states the work and the triggers, in third person. Vague text is not discoverable.
- Directory name is the ID: lowercase kebab-case, unique across sources. Keep it aligned with the folder.
- Body contains only context the model lacks. Delete explanations it already knows.
- Match specificity to fragility: exact commands for fragile sequences, guidance for context-dependent work.
- Supporting files sit one level below `SKILL.md` and are linked directly from it. No nested reference chains.
- Omit time-sensitive claims and option lists longer than needed.

## Workflow

1. Scan existing skills for duplicate IDs and overlapping descriptions.
2. Draft the description first: `<work>. Use when <triggers>.`
3. Place the folder in the matching `XX-XX` / `NN-name` category; take the next decimal slot.
4. Write `SKILL.md`: frontmatter, then a short body with a workflow and one concrete example if useful.
5. Test on three real tasks. If ignored or misapplied, fix the description or rule prominence — not the model.
6. Verify: unique path-derived ID, non-empty third-person description, body under 500 lines, references one level deep.

## Report

Give the skill path, its ID, and the three test outcomes. Do not claim verification without running the tests.
