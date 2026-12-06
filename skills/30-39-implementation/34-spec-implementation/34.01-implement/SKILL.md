---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

<!-- AI-generated documentation (not reviewed by a human) -->
Call the Skill tool with "41.01-tdd" where possible, at pre-agreed seams.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, commit your work to the current branch.

<!-- AI-generated documentation (not reviewed by a human) -->
Then call the Skill tool with "42.03-code-review" to review the work. Commit any fixes on top.
