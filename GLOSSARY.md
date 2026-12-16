# Glossary

The shared language for this OpenCode configuration: the agents, skills, and workflows used to make software.

## Organization

The glossary is organized into **Platform**, **Agents**, and **Skills**, followed by topic sections in alphabetical order. Entries within each section are alphabetical.

## Platform

**Model**:
A language model that an **Agent** runs on.
_Avoid_: agent, bot

**OpenCode**:
The agent platform this configuration runs on.
_Avoid_: IDE, editor

## Agents

**Agent**:
A named OpenCode persona with one job and one set of permissions.
_Avoid_: bot, assistant, model

**Build**:
OpenCode's built-in `build` **Agent**, distinct from this configuration's
custom **Builder**.
_Avoid_: Builder

**Builder**:
The global custom `builder` **Agent** that implements application code from a
ready handoff; it does not edit tests, specifications, or documentation.
_Avoid_: Build, coder

<!-- AI-generated documentation (not reviewed by a human) -->
**Manager**:
The **Agent** responsible for housekeeping, routing, integration, and final
verification; it routes substantive review to Reviewer.
_Avoid_: orchestrator, supervisor

<!-- AI-generated documentation (not reviewed by a human) -->
**Model council**:
A design workflow that solicits independent proposals on distinct models, has
fresh blind judges score anonymized proposals, and returns the choice to the user
or **Synthesizer**.
_Avoid_: debate, panel

**Off-track behavior**:
An observable **Agent** response or action that conflicts with the active task’s agreed expectations or applicable instructions.

<!-- AI-generated documentation (not reviewed by a human) -->
**Plan**:
OpenCode's built-in `plan` **Agent**, disabled in this configuration.
_Avoid_: Planner

<!-- AI-generated documentation (not reviewed by a human) -->
**Planner**:
The global custom `planner` **Agent** that shapes design decisions and runs an
on-demand **Model council** when no check distinguishes viable alternatives.
_Avoid_: Plan, architect, designer

<!-- AI-generated documentation (not reviewed by a human) -->
**Reviewer**:
The global custom `reviewer` **Agent** that runs a **Team of reviewers** for
substantive Builder work, investigates routed defects read-only, writes the
human-review packet, and routes approved fixes to Builder and tests to Tester.
_Avoid_: Build, Builder

**Scribe**:
The **Agent** responsible for standalone specifications and documentation,
source comments/docstrings, and approved OpenCode configuration.
_Avoid_: writer, config agent

<!-- AI-generated documentation (not reviewed by a human) -->
**Synthesizer**:
The read-only subagent that merges **Model council** proposals and judge
results into one design proposal.
_Avoid_: judge, merger

<!-- AI-generated documentation (not reviewed by a human) -->
**Team of reviewers**:
The set of fresh read-only `explore` subagents launched by Reviewer, each with
one review job; Standards and Spec are default lenses, with risk-based
specialists and fresh rechecks.
_Avoid_: review panel, reviewer swarm

## Skills

**Flow**:
An accepted synonym for **Workflow**.

**Loaded skill**:
A **Skill** whose full instructions are in the current **Context window**.
_Avoid_: active skill, open skill

**Main flow**:
The idea-to-ship **Workflow**.
_Avoid_: default flow, happy path

**Model-invoked skill**:
A **Skill** that the user or the model can start.
_Avoid_: automatic skill, auto skill

**On-ramp**:
A starting situation that generates work and merges onto the **Main flow**.
_Avoid_: entry point, intake

**Router skill**:
A user-invoked **Skill** that names other **Skills** and when to reach for each.
_Avoid_: index skill, menu skill

**Skill**:
A reusable instruction set that an **Agent** loads on demand; not a workplace skill.
_Avoid_: command, prompt, tool

**Skill catalog**:
The always-loaded list of **Skill** names and descriptions.
_Avoid_: skill list, skill index

**Skill ID**:
The path-derived identifier `NN.NN-name` that OpenCode advertises for a **Skill**.
_Avoid_: slug, skill name

**SKILL.md**:
The file that holds a **Skill**'s instructions.
_Avoid_: skill file, prompt file

**Skill tool**:
The OpenCode tool that loads a **Skill**'s instructions into the **Context window**.
_Avoid_: skill command

**Standalone skill**:
A **Skill** outside the **Main flow** and its **On-ramps**.
_Avoid_: utility skill, misc skill

**Skill ID**:
The path-derived identifier `NN.NN-name` that OpenCode advertises for a **Skill**.
_Avoid_: slug, skill name

**Skill catalog**:
The always-loaded list of **Skill** names and descriptions.
_Avoid_: skill list, skill index

**Loaded skill**:
A **Skill** whose full instructions are in the current **Context window**.
_Avoid_: active skill, open skill

**User-invoked skill**:
A **Skill** that only the user can start.
_Avoid_: manual skill, explicit skill

**Workflow**:
A path through **Skills** for one kind of work.
_Avoid_: pipeline

## Clean Code

**Clean Code Principles**:
The standard for code that others can read, understand, change, extend, and
maintain, summarized from Robert C. Martin's *Clean Code* and applied by the
**clean-refactor** skill.
_Avoid_: style guide, best practices

## Discovery and delivery

**Agent-ready**:
A **Ticket** or **Issue** with enough context and acceptance criteria for an **Agent** to start without more decisions; the tracker label is `ready-for-agent`.
_Avoid_: ready, groomed

**Blocking edge**:
A dependency that gates a **Ticket**.
_Avoid_: blocker, dependency

**Build ticket**:
A **Ticket** that delivers a **Tracer bullet** slice.
_Avoid_: implementation ticket

**Issue**:
An item in the **Issue tracker** that may be raw, triaged, or turned into **Tickets**.
_Avoid_: task, bug

**Issue tracker**:
The system that holds incoming **Issues**, **Spec** records, and **Ticket** records.
_Avoid_: backlog, task list

**Spec**:
The agreed contract for a change.
_Avoid_: requirements doc, design doc

**Ticket**:
A unit of work tracked in the **Issue tracker**, either a **Build ticket** or a **Decision ticket**.
_Avoid_: task, work item

**Tracer bullet**:
A narrow end-to-end slice that proves the path through every layer.
_Avoid_: proof of concept, spike

**Triage**:
The state machine that turns incoming **Issues** into **Agent-ready** work.
_Avoid_: sorting, backlog grooming

**Vertical slice**:
A narrow end-to-end path through every layer; a **Tracer bullet** is one.
_Avoid_: horizontal slice

<!-- AI-generated documentation (not reviewed by a human) -->
## Documentation

<!-- AI-generated documentation (not reviewed by a human) -->
**Visual explanation**:
A diagram or schematic picture that makes a concept's or plan's structure,
flow, or relationships easier to understand.
_Avoid_: chart, infographic, visual aid

## Domain docs

**ADR**:
A record of a hard-to-reverse decision that needs context.
_Avoid_: decision log, design doc

**Context**:
A bounded area of the project with its own **Glossary** and, when needed, **ADR**s.
_Avoid_: domain, module

**Domain model**:
A **Context**'s precise language and the relationships between its concepts.
_Avoid_: ontology, data model

**Glossary**:
A **Context**'s vocabulary artifact, at `GLOSSARY.md`.
_Avoid_: dictionary, vocabulary list

**Glossary map**:
The repo-root artifact that lists a multi-context repo's **Glossaries** and their relationships.
_Avoid_: glossary index

**Multi-context**:
A repository layout with a **Glossary map** at the root and one **Glossary** per **Context**.
_Avoid_: monorepo, multi-repo

**Single-context**:
A repository layout with one **Glossary** at the root and no **Glossary map**.
_Avoid_: simple repo

## Generated contentimplenting

**Deletion marker**:
The AI-generated annotation left where generated content is deleted.
_Avoid_: tombstone

**Human review tag**:
The timestamp at the top of a file that clears AI review markers.
_Avoid_: sign-off, approval stamp

**Review marker**:
The AI-generated annotation above generated content.
_Avoid_: watermark, stamp

**Slop**:
Low-value generated content that adds cost without earning its place.
_Avoid_: cruft, bloat

## Grilling

**Design tree**:
The branching structure of decisions in a **Grilling**.
_Avoid_: decision map

**Frontier**:
The work items or decisions whose prerequisites are settled and that can be acted on now.
_Avoid_: queue, backlog, next up

**Grilling**:
A relentless interview that resolves a **Design tree** in rounds.
_Avoid_: interview, Q&A

## Research

**Anecdotal source**:
An individual account or undisclosed-method claim, used for leads and vocabulary only.
_Avoid_: evidence

**Citation**:
A reference that names a source's owner, title, release date, URL, access date, and **Source tier**.
_Avoid_: link, footnote

**Evidence brief**:
A **Research note** that summarizes evidence for a design decision.
_Avoid_: report, summary

**Explicit evidence**:
A claim stated directly in a source.
_Avoid_: direct evidence

**Inferred evidence**:
A claim derived by analysis from **Explicit evidence**, labeled with its basis.
_Avoid_: assumption, guess

**Playbook**:
A **Research note** that records a resolved method for a future **Skill**.
_Avoid_: guide, manual

**Primary source**:
The original material that owns a fact, such as an official document, source code, or a live **Session**.
_Avoid_: source, reference

**Recency threshold**:
The maximum age allowed for a data type before a source is refreshed or labeled stale.
_Avoid_: freshness rule

**Reference period**:
The time a dataset describes, distinct from its release date.
_Avoid_: data period

**Research branch**:
A throwaway Git branch that holds a **Research note**, pushed but never merged.
_Avoid_: research worktree, scratch branch

**Research note**:
A cited Markdown file that records the findings of a research task.
_Avoid_: research doc, report

**Research protocol**:
The rules for **Source tier**, **Recency threshold**, **Citation**, and **Unresolved conflict**.
_Avoid_: research guide

**Scope check**:
The first test for an **Unresolved conflict**: whether two claims address the same question, population, geography, and time window.
_Avoid_: comparison

**Secondary source**:
A lossy write-up or summary of a **Primary source**.
_Avoid_: source, reference

**Source pack**:
A named set of sources organized by **Source slot** and **Source tier** for one research domain.
_Avoid_: source list, bibliography

**Source slot**:
A domain-agnostic role that a source fills, such as occupational taxonomy or labor statistics.
_Avoid_: bucket, category

**Source tier**:
The trust level of a source: T1 primary, T2 reputable secondary, or T3 anecdotal; T1* is employer-owned evidence for that employer only.
_Avoid_: rank, grade

**Tier precedence**:
The rule that T1 beats T2 beats T3 on the same scoped claim.
_Avoid_: source ranking

**Unresolved conflict**:
Two evidence claims that differ in value or scope and must be reported separately, never averaged.
_Avoid_: discrepancy, contradiction

## Sessions and handoffs

**Agent environment**:
The instructions, checks, and tooling that shape an **Agent**'s behavior across **Sessions**.
_Avoid_: setup, config

**Chatbot**:
A chat interface that continues work without access to this repo, its filesystem, or OpenCode tools.
_Avoid_: external agent, bot

**Clause**:
One instruction in a **Reply contract**.
_Avoid_: item, bullet

**Context budget**:
The amount of material a destination can accept.
_Avoid_: token limit, window

**Context window**:
The material a model can use in its current **Session**.
_Avoid_: memory, chat history

**Handoff**:
A portable account of a **Session** that another **Agent** or **Chatbot** can continue from.
_Avoid_: pack, export, context dump

**Harness**:
The agent runtime a **Session** runs in: tool, model, and working directory.
_Avoid_: runtime, setup

**Instructions**:
The part of a **Handoff** that carries the **Send-grill** answers and the task-relevant `AGENTS.md` text.
_Avoid_: prompt, system prompt

**Phase**:
A chunk of work inside a **Session**.
_Avoid_: stage, step

**Phase boundary**:
The boundary between two **Phases** in a **Session**.
_Avoid_: checkpoint, milestone

**Reply contract**:
The instructions that tell a **Chatbot** what to write back and in what order.
_Avoid_: output format, response template

**Send**:
The destination and instructions for a **Handoff** or questionnaire.
_Avoid_: message, delivery

**Send-grill**:
The **Grilling** round about a **Handoff**'s destination and instructions, not about its subject.
_Avoid_: pre-flight, questionnaire

**Session**:
One OpenCode conversation with its own **Context window**.
_Avoid_: chat, thread

<!-- AI-generated documentation (not reviewed by a human) -->
**Session definition**:
The user-approved, session-scoped record of a **Session**'s goal, scope,
success criteria, stop conditions, constraints, and context pointers. Later
**Agents** use it as the authoritative expectation for the **Session**.
_Avoid_: prompt, plan, brief

**Smart zone**:
The part of the **Context window** where the model still reasons sharply.
_Avoid_: green zone

**Subagent**:
A child **Session** with a fresh **Context window**, often run in the background while the parent continues.
_Avoid_: helper agent, worker, background agent

**Subject**:
The matter a **Handoff** or **Chatbot** works on, as distinct from the reply it writes.
_Avoid_: topic, task

**Summary**:
A condensed account of the current **Context window**.
_Avoid_: transcript, recap

**Test harness**:
A repeatable command that exercises a project's behavior and reports pass or fail.
_Avoid_: test runner, check script

<!-- AI-generated documentation (not reviewed by a human) -->
## Spec authoring

<!-- AI-generated documentation (not reviewed by a human) -->
**Bundled schema**:
The fallback JSON Schema shipped beside the sdd-yaml-spec **Skill**, used when a repository has no **Repo schema**.
_Avoid_: canonical schema, default schema

<!-- AI-generated documentation (not reviewed by a human) -->
**Repo schema**:
A repository's own JSON Schema for its specs, found through project instructions or the spec directory; authoritative when present.
_Avoid_: local schema, project schema

## Taxonomy

**Area**:
A two-digit group of **Categories**, written `XX-XX-name`.
_Avoid_: section, top folder

**Category**:
A two-digit group of **IDs** inside an **Area**, written `NN-name`.
_Avoid_: folder, group

**ID**:
One thing in a **Category**, written `NN.NN-name`.
_Avoid_: item number, slot

**Johnny Decimal**:
The numbering system that names **Areas**, **Categories**, and **IDs**.
_Avoid_: numbering scheme, folder scheme

## Wayfinding

**AFK**:
Away from keyboard: a **Ticket** or **Phase** an **Agent** can resolve without the user.
_Avoid_: autonomous

**Child ticket**:
A **Ticket** linked to a parent **Map** or **Issue**.
_Avoid_: subtask

**Decision ticket**:
A **Ticket** that resolves a question rather than delivering a build slice; its `wayfinder:<type>` label names research, prototype, grilling, or task.
_Avoid_: question ticket

**Destination**:
The outcome a **Map** is finding its way to.
_Avoid_: goal, target

**Fog of war**:
In-scope decisions that are not yet sharp enough to become **Decision tickets**.
_Avoid_: backlog, someday

**HITL**:
Human in the loop: a **Ticket** or **Phase** worked with a human who speaks for themselves.
_Avoid_: interactive

**Map**:
The single **Issue** that indexes a **Wayfinding** effort's decisions and **Fog of war**.
_Avoid_: board, plan

**Wayfinding**:
The **Workflow** that charts a **Map** of **Decision tickets** for work too large for one **Session**.
_Avoid_: exploration

## Writing for agents

**AGENTS.md**:
The standing instructions that an **Agent** reads before work.
_Avoid_: rules file, config, steering file

**Cognitive load**:
The cost on a human of knowing which document to reach for.
_Avoid_: overhead, friction

**Context load**:
The cost of always-loaded material on the **Context window**.
_Avoid_: overhead, token cost

**Context pointer**:
A reference plus the condition that makes an **Agent** reach it.
_Avoid_: link, reference

**Leading word**:
A compact pretrained concept that anchors a region of behavior.
_Avoid_: keyword, buzzword

**Navigation pointer**:
A **Context pointer** that helps an **Agent** find a file.
_Avoid_: link, reference

**Progressive disclosure**:
Moving material behind a **Context pointer** so the main document stays legible.
_Avoid_: lazy loading, deferral
