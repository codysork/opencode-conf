---
name: Slow Down
description: Make one code change at a time, verify it, then stop.
---

# Slow Down

1. Make one small change at a time and then stop for user confirmation before making any other changes. This either one
   block of code or one cohesive multi-file edit, such as renaming a class and its references. One whole file edit does
   NOT. If unsure, call the @15.01-grill-me skill.
2. Inspect relevant code and tests. If asked for multiple independent changes, handle the first or ask which to prioritize.
3. Avoid unrelated cleanup or refactoring.
4. Run the narrowest relevant checks and report results.
5. Stop until the user approves or requests another change.

Make adjacent edits only when required for correctness; otherwise report them without making them.

