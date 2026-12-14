# Skill authoring examples

These examples are schematic, not copy-ready instructions. Ground each Skill in its real
task and project sources. Prefer examples that show the difference between precise
guidance and a tempting mistake.

## Description

- **Bad:** `Helps with data. Use whenever a file is involved.`
- **Good:** Normalizes a user-provided CSV to the project's import format. Use when
  preparing a file for that import.
- **Why:** The good description names one job and a concrete trigger.

## Workflow

- **Bad:** `Read the input, do the work, and check the result.`
- **Good:**
  1. Read the input and the project's import format. Done when required columns and the
     output path are known.
  2. Map input columns. Done when each required output column has a source or a blocker
     is recorded.
  3. Write a new output file. Done when it matches the format and leaves the original
     unchanged.
- **Why:** Each step has an observable result; blockers are recorded instead of guessed
  away.

## Gates

- **Bad:** `Check the path before continuing.`
- **Good:** Before writing, confirm the output path differs from the input path. Pass
  only if it does; otherwise stop and ask before overwriting.
- **Why:** The pass condition is binary, and failure has a safe response.

## Hard stops

- **Bad:** `If required values are missing, do your best.`
- **Good:** Stop if a required column has no source mapping. Report the column and ask
  the user for a mapping; do not invent one.
- **Why:** The stop condition and handoff are explicit.

## Completion check

- **Bad:** `Done when the output looks good.`
- **Good:** Confirm the output exists at the agreed path, matches the required format,
  leaves the input unchanged, and reports unresolved rows.
- **Why:** A reviewer can check each condition without guessing what “good” means.
