---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

<!-- AI-generated documentation (not reviewed by a human) -->
Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

<!-- AI-generated documentation (not reviewed by a human) -->
Tester owns `tdd`: wait for Tester's failing behavior test at each pre-agreed seam before implementing a slice, and do not load `tdd`. Stop and route test changes to Tester when a test needs to change.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, commit your work to the current branch.

<!-- AI-generated documentation (not reviewed by a human) -->
Reviewer owns `code-review`: stop and hand off review to Reviewer instead of loading `code-review` yourself. Commit any fixes on top after review.
