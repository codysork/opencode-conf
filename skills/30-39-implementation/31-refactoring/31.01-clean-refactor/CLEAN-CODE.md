<!-- AI-generated documentation (not reviewed by a human) -->
# Clean Code Principles

<!-- AI-generated documentation (not reviewed by a human) -->
This is a practical summary of Robert C. Martin's *Clean Code*, based on
[wojteklu's summary](https://gist.githubusercontent.com/wojteklu/73c6914cc446146b8b533c0988cf8d29/raw/c7a44d774fc3b09a0d5f0f58888550ba0ac694b9/clean_code.md).
Use these principles as heuristics, not rigid rules. Project conventions,
language idioms, behavior-preservation requirements, and scope take precedence.

<!-- AI-generated documentation (not reviewed by a human) -->
## General Rules

- Follow standard conventions.
- Keep designs simple; reduce unnecessary complexity.
- Leave the touched area cleaner than you found it.
- Find and address root causes.

<!-- AI-generated documentation (not reviewed by a human) -->
## Design Rules

- Keep configurable data at a high level.
- Prefer polymorphism to `if`/`else` or `switch` statements when it clarifies
  the design.
- Separate multithreading code.
- Avoid over-configurability.
- Use dependency injection where it fits the existing design.
- Follow the Law of Demeter: know only direct dependencies.

<!-- AI-generated documentation (not reviewed by a human) -->
## Understandability Tips

- Be consistent across similar code.
- Use explanatory variables when they clarify intent.
- Encapsulate boundary conditions in one place.
- Prefer dedicated value objects to primitive types when they clarify meaning.
- Avoid logical dependencies between methods.
- Prefer positive conditionals.

<!-- AI-generated documentation (not reviewed by a human) -->
## Names Rules

- Choose descriptive, unambiguous, meaningful names.
- Use pronounceable and searchable names.
- Replace magic numbers with named constants.
- Avoid encoded names, such as unnecessary prefixes or type information.

<!-- AI-generated documentation (not reviewed by a human) -->
## Functions Rules

- Keep functions small and focused on one thing.
- Use descriptive names and prefer fewer arguments.
- Prefer functions without side effects; keep necessary effects explicit.
- Avoid flag arguments; use distinct functions for distinct behaviors.

<!-- AI-generated documentation (not reviewed by a human) -->
## Comments Rules

- Prefer clear code over explanatory comments.
- Avoid redundant or obvious comments.
- Do not add comments to closing braces or keep commented-out code.
- Use comments to explain intent, clarify code, or warn about consequences.

<!-- AI-generated documentation (not reviewed by a human) -->
## Source Code Structure

- Separate concepts vertically; keep related code close.
- Declare variables near their use; keep dependent and similar functions close.
- Order functions from high-level flow to supporting details.
- Keep lines short, avoid horizontal alignment, and use whitespace meaningfully.
- Preserve consistent indentation.

<!-- AI-generated documentation (not reviewed by a human) -->
## Objects and Data Structures

- Hide internal structure; prefer data structures where appropriate.
- Avoid hybrids that mix object and data-structure behavior.
- Keep objects small, focused, and low in instance state.
- Keep base classes independent of derived classes.
- Prefer focused functions over passing code to select behavior.
- Prefer non-static methods when behavior or dependencies belong to an instance.

<!-- AI-generated documentation (not reviewed by a human) -->
## Tests

- Keep tests readable, fast, independent, and repeatable.
- Use one assertion per test.

<!-- AI-generated documentation (not reviewed by a human) -->
## Code Smells

Review for rigidity, fragility, immobility, needless complexity, needless
repetition, and opacity. Treat these as signals to investigate—not automatic
reasons to refactor outside the requested scope.
