# Workflow

<!--
Copy this file to a repository root as WORKFLOW.md.
Keep only the sections this repository needs; headings and order are suggestions.
Remove this note and every unused section before use.
-->

## Steps

<!--
List explicit numbered steps and the agent(s) performing each.
Mark preliminary setup as Step 0; name every step and any gate or loop.
State whether steps may run simultaneously and how a Worker is started.
-->

- **Step 0 (preliminary) — [Setup]** — Agent: **[Agent]**. [Repository or environment readiness.]
- **Step 1 — [Stage name]** — Agent: **[Agent]**. [What the step does, its gate, and its handoff.]
- **Step N — [Stage name]** — Agent: **[Agent]**. [What the step does; mark loops as “Steps N and M loop”.]

## Routing

[Which agents handle which kinds of work, and when to route or stop.]

## Gates

[Approvals, reviews, or conditions required before moving between steps.]

## Checks

[Commands and evidence required before reporting completion.]

## Escalation

[Stop conditions, conflicts, and questions to raise with the user.]
