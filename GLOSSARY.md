<!-- AI-generated documentation (not reviewed by a human) -->
# Skills Library

The shared language for this OpenCode configuration: the agents, skills, and workflows used to make software.

## Agents

**Agent**:
A named OpenCode persona with one job and one set of permissions.
_Avoid_: bot, assistant, model

**Manager**:
The **Agent** responsible for housekeeping, verification, and the final check.
_Avoid_: orchestrator, supervisor

**Plan**:
The **Agent** responsible for design.
_Avoid_: architect, designer

**Build**:
The **Agent** responsible for implementation.
_Avoid_: developer, coder

**Meta**:
The **Agent** responsible for OpenCode configuration.
_Avoid_: config agent, admin

## Skills

**Skill**:
A reusable instruction set that an **Agent** loads on demand.
_Avoid_: command, prompt, tool

**SKILL.md**:
The file that holds a **Skill**'s instructions.
_Avoid_: skill file, prompt file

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

**Model-invoked skill**:
A **Skill** that the user or the model can start.
_Avoid_: automatic skill, auto skill

**Flow**:
A path through **Skills** for one kind of work.
_Avoid_: pipeline, workflow

**Main flow**:
The idea-to-ship **Flow**.
_Avoid_: default flow, happy path

**On-ramp**:
A starting situation that generates work and merges onto the **Main flow**.
_Avoid_: entry point, intake

**Phase boundary**:
The boundary between two chunks of work in a **Session**.
_Avoid_: checkpoint, milestone

## Sessions and handoffs

**Session**:
One OpenCode conversation with its own **Context window**.
_Avoid_: chat, thread

**Context window**:
The material a model can use in its current **Session**.
_Avoid_: memory, chat history

**Subagent**:
A child **Session** with a fresh **Context window**.
_Avoid_: helper agent, worker

**Handoff**:
A portable account of a **Session** that another **Agent** or **Chatbot** can continue from.
_Avoid_: pack, export, context dump

**Summary**:
A condensed account of the current **Context window**.
_Avoid_: transcript, recap

**Chatbot**:
A chat interface that continues work without access to this repo, its filesystem, or OpenCode tools.
_Avoid_: external agent, bot

**Send-grill**:
The **Grilling** round about a **Handoff**'s destination and instructions, not about its subject.
_Avoid_: pre-flight, questionnaire

## Grilling

**Grilling**:
A relentless interview that resolves a **Design tree** in rounds.
_Avoid_: interview, Q&A

**Frontier**:
The decisions whose prerequisites are settled.
_Avoid_: queue, backlog

**Design tree**:
The branching structure of decisions in a **Grilling**.
_Avoid_: decision map

## Taxonomy

**Johnny Decimal**:
The numbering system that names **Areas**, **Categories**, and **IDs**.
_Avoid_: numbering scheme, folder scheme

**Area**:
A two-digit group of **Categories**, written `XX-XX-name`.
_Avoid_: section, top folder

**Category**:
A two-digit group of **IDs** inside an **Area**, written `NN-name`.
_Avoid_: folder, group

**ID**:
One thing in a **Category**, written `NN.NN-name`.
_Avoid_: item number, slot

## Discovery and delivery

**Spec**:
The agreed contract for a change.
_Avoid_: requirements doc, design doc

**Ticket**:
A **Tracer bullet** slice of work that can finish on its own.
_Avoid_: task, issue

**Tracer bullet**:
A narrow end-to-end slice that proves the path through every layer.
_Avoid_: proof of concept, spike

**Blocking edge**:
A dependency that gates a **Ticket**.
_Avoid_: blocker, dependency

**Triage**:
The state machine that turns incoming issues into agent-ready work.
_Avoid_: sorting, backlog grooming

**Issue tracker**:
The system that holds incoming issues, **Spec** records, and **Ticket** records.
_Avoid_: backlog, task list

## Writing for agents

**AGENTS.md**:
The standing instructions that an **Agent** reads before work.
_Avoid_: rules file, config

**Context pointer**:
A reference plus the condition that makes an **Agent** reach it.
_Avoid_: link, reference

**Progressive disclosure**:
Moving material behind a **Context pointer** so the main document stays legible.
_Avoid_: lazy loading, deferral

**Leading word**:
A compact pretrained concept that anchors a region of behavior.
_Avoid_: keyword, buzzword

**Context load**:
The cost of always-loaded material on the **Context window**.
_Avoid_: overhead, token cost

**Cognitive load**:
The cost on a human of knowing which document to reach for.
_Avoid_: overhead, friction

## Domain docs

**Domain model**:
The project's precise language and the relationships between its concepts.
_Avoid_: ontology, data model

**Glossary**:
The repo-root artifact that records the **Domain model**'s terms.
_Avoid_: dictionary, vocabulary list

**ADR**:
A record of a hard-to-reverse decision that needs context.
_Avoid_: decision log, design doc

**Review marker**:
The AI-generated annotation above generated content.
_Avoid_: watermark, stamp

**Human review tag**:
The timestamp at the top of a file that clears AI review markers.
_Avoid_: sign-off, approval stamp
