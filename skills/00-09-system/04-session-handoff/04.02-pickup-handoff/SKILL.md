---
name: pickup-handoff
description: Resume work from a handoff document created by another agent.
argument-hint: "What should you focus on next?"
disable-model-invocation: true
---

Read the handoff document from the OS temporary directory (`$TMPDIR`, else `/tmp`; `%TEMP%` on Windows). If there are several, use the most recent relevant one; if unclear, ask which to use.

Treat it as context, then verify referenced files, diffs, plans, and other artifacts before acting. Invoke the listed suggested skills where appropriate. If arguments were provided, prioritize that focus.

Continue the work without rewriting the handoff or duplicating information already captured in referenced artifacts. Flag missing or conflicting context instead of guessing.

