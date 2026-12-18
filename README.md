# Cody's OpenCode Configuration

This repository holds Cody's OpenCode configuration: the standing instruction file, custom agents, and a Johnny Decimal
library of skills. It is inspired by Matt Pocock's skills library:
[mattpocock/skills](https://github.com/mattpocock/skills). Each table links to the file that defines the agent or 
skill.

The repo's [AGENTS.md](AGENTS.md) is the standing instruction file OpenCode loads for work here. It sets the defaults that shape an LLM's output and actions: concision, root-cause fixes, simple designs, AI review markers, clean-code standards, and verification. Read it before changing anything.

<!-- AI-generated documentation (not reviewed by a human) -->
The repo's [ROUTING.md](ROUTING.md) maps every non-deprecated skill to the primary agents that may load it and records its invocation reach.

## Contents

- [Agents](#agents)
- [00-09 System](#00-09-system)
- [10-19 Discovery Planning](#10-19-discovery-planning)
- [20-29 Design Architecture](#20-29-design-architecture)
- [30-39 Implementation](#30-39-implementation)
- [40-49 Testing Quality](#40-49-testing-quality)
- [60-69 Delivery Operations](#60-69-delivery-operations)
- [70-79 Documentation](#70-79-documentation)
- [90-99 Archive Experiments](#90-99-archive-experiments)

## Agents

<!-- AI-generated documentation (not reviewed by a human) -->
| AGENT | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- |
| [manager](agents/manager.md) | Keeps repositories healthy as the entry point, workflow orchestrator, and final check. | Sweeps repository state, asks the user to invoke follow-workflow when WORKFLOW.md exists, triages requests, routes review and defect investigation to Reviewer and authored docs to Scribe, audits docs, and verifies integrated changes without repeating evidenced checks. | Housekeeping, workflow orchestration, triage, documentation audits, and final verification. |
| [planner](agents/planner.md) | Designs changes and runs an on-demand model council when no check can distinguish alternatives. | Inspects the repository, compares options, drafts planning in conversation, confirms the council trigger, runs proposals and blind judging, and hands the decision to the user; Scribe records planning documents. | Design decisions, plan drafts, and unresolved tradeoffs. |
| [reviewer](agents/reviewer.md) | Runs a team of read-only reviewers for substantive Builder work and investigates routed defects. | Launches fresh read-only `explore` reviewers with Standards and Spec lenses plus risk-based specialists, reports findings first, and routes approved fixes to Builder, tests to Tester, and docs to Scribe. Uses a different manually selected model for substantive reviews. | Substantive reviews, routed debugging, and review verification. |
| [scribe](agents/scribe.md) | Writes specifications, planning, and documentation, comments, and approved OpenCode configuration. | Edits approved docs, specs, Planner-generated planning and research documents, comments/docstrings, and agent-environment configuration after impact review. | Standalone docs/specs, recorded planning, comments, `AGENTS.md`, and OpenCode configuration. |
| [tester](agents/tester.md) | Writes behavior tests from ready handoffs. | Writes one behavior test per agreed slice, confirms its expected failure, and hands off to Builder. | Testable behavior that should be verified before implementation. |
| [builder](agents/builder.md) | Implements application code from a ready handoff. | Reads project instructions and specs, edits application code, and runs documented checks including the full test suite when available. | Approved implementation work. |
| [synthesizer](agents/synthesizer.md) | Merges model-council proposals and judge results. | Read-only subagent that combines proposals into one design with disagreements, risks, and open questions. | User-requested synthesis after council judging. |
| [council-one](agents/council-one.md) | Model-council proposal or blind judge on DeepSeek V4.1 Flash. | Produces an independent proposal or scores anonymized proposals read-only. | Council proposals and blind judging. |
| [council-two](agents/council-two.md) | Model-council proposal or blind judge on GPT-6 Luna. | Produces an independent proposal or scores anonymized proposals read-only. | Council proposals and blind judging. |
| [council-three](agents/council-three.md) | Model-council proposal or blind judge on Claude Haiku 5.5. | Produces an independent proposal or scores anonymized proposals read-only. | Council proposals and blind judging. |

Planner replaces OpenCode's built-in `plan` agent, which is disabled in
`opencode.jsonc`; built-in `build` is also disabled. The links above point to
profile files in this repository. Verify discovery from each target project
with `opencode debug agents`. Manager remains the configured default; do not
disable built-in Build until Manager is discovered wherever that default is
expected.

## 00-09 System

<!-- AI-generated documentation (not reviewed by a human) -->
| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 00.01 | [ask-matt](skills/00-09-system/00-skill-routing/00.01-ask-matt/SKILL.md) | Routes a request to the right skill or flow. | Maps the idea-to-ship main flow, on-ramps, standalone skills, and phase boundaries. | Use when unsure which skill fits or which step comes next. |
| 00.02 | [skill-router](skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md) | Routes the active agent using repository-root ROUTING.md. | Validates ROUTING.md against installed SKILL.md frontmatter, lists skills by ownership and invocation reach, has Manager route other agents, and asks Manager to request follow-workflow when WORKFLOW.md exists. | Use at task start, when changing repositories, or when unsure which skill fits the active agent's job. |
| 01.01 | [wait-what](skills/00-09-system/01-communication/01.01-wait-what/SKILL.md) | Recovers a message that did not land. | Re-pitches the last message with context, in Simplified Technical English and glossary terms. | Use after confusion, unexplained jargon, or a lost thread. |
| 02.01 | [session-definition](skills/00-09-system/02-agent-instructions/02.01-session-definition/SKILL.md) | Establishes a user-approved session definition at session start. | Drafts the definition, gets explicit user approval, writes or revises the session-scoped file, applies the role rule, and stops when a definition is missing. | Use at the start of a new session, when no approved definition exists, or to revise one. |
| 02.02 | [the-fuck](skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md) | User-invoked light reset for initial or isolated agent drift. | Re-reads the request, agent instructions from their sources, and session definition, corrects the specific miss, and verifies; leaves stronger recovery to the user. | Use after an initial drift, task misread, or missed instruction. |
| 02.03 | [what-in-the-actual-fuck](skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md) | User-invoked recovery for continued agent failure. | Pauses work, gives a fresh subagent the definition and instruction-source paths plus verbatim user messages, requests independent diagnosis, waits for user-controlled recovery, then guides one verified correction. | Use when the agent remains off track after correction or a clear repeated pattern emerges. |
| 02.04 | [session-cleanup](skills/00-09-system/02-agent-instructions/02.04-session-cleanup/SKILL.md) | User-invoked cleanup that deletes the current session's definition. | Verifies the canonical path and header, gets explicit confirmation, removes only that file, and verifies absence. | Use when finishing a session and removing its temporary definition. |
| 02.05 | [follow-workflow](skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md) | User-invoked workflow loader and progress display for Manager. | Reads the repository-root WORKFLOW.md (workspace-root fallback), shows the full workflow first then an outline with the current Workflow step at each call and step start/end, supports user-requested simultaneous steps, checks Manager's role and permissions, and stops on conflicts; absence leaves no predefined workflow. | Use when Manager should follow a repository's WORKFLOW.md or show its current step. |
|  03.01 | [skill-creation](skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL.md) | Creates discoverable, low-cost OpenCode skills. | Drafts the description first, places the skill in a Johnny Decimal slot, writes a concise body, updates ROUTING.md, verifies structure, and hands it off for human review. | Use to add a skill, sharpen a description, or tighten a SKILL.md. |
| 03.02 | [writing-for-agents](skills/00-09-system/03-agent-authoring/03.02-writing-for-agents/SKILL.md) | Makes documents agents consume predictable. | Explains context pointers, information hierarchy, completion criteria, leading words, and pruning. | Use when writing skills, AGENTS.md or CLAUDE.md, or pointed-at docs. |
| 03.03 | [agent-creation](skills/00-09-system/03-agent-authoring/03.03-agent-creation/SKILL.md) | Creates and revises OpenCode V2 agent profiles. | Drafts Markdown agent files or requested JSONC entries, gates behavior changes, and checks discovery, effective access, and role/risk-selected scenarios. | Use to create or revise an OpenCode agent profile. |
| 04.01 | [handoff](skills/00-09-system/04-session-handoff/04.01-handoff/SKILL.md) | Makes work portable to a fresh agent session. | Writes a conversation summary to the OS temp directory with suggested skills and references instead of duplicated content. | Use for a new harness, directory, colleague, or mid-phase fork. |
| 04.02 | [pickup-handoff](skills/00-09-system/04-session-handoff/04.02-pickup-handoff/SKILL.md) | Resumes work from another agent's handoff. | Reads the latest relevant handoff, verifies referenced artifacts, and continues without rewriting it. | Use when taking over a handed-off session. |
| 04.03 | [to-chatbot](skills/00-09-system/04-session-handoff/04.03-to-chatbot/SKILL.md) | Makes a session portable to a chatbot. | Grills the send, summarizes the context, includes loaded skills and task-relevant AGENTS.md text, then writes a handoff file and prints a copyable message. | Use when continuing work in a chat UI without repo access. |
| 06.01 | [johnny-decimal](skills/00-09-system/06-taxonomy/06.01-johnny-decimal/SKILL.md) | Keeps numbered folders findable and stable. | Assigns area, category, and ID slots, names directories, and updates references without renumbering gaps. | Use to place a new item, merge categories, or rename a numbered directory. |
| 07.01 | [retro](skills/00-09-system/07-retrospectives/07.01-retro/SKILL.md) | Improves the agent's environment after a session. | Reviews primary sources and proposes navigation, automated-check, standards, and tooling fixes by severity. | Use after a build, a sideways session, or repeated mistakes. |
| 08.01 | [setup-matt-pocock-skills](skills/00-09-system/08-skill-setup/08.01-setup-matt-pocock-skills/SKILL.md) | Configures a repo for the engineering skills. | Records the issue tracker, triage labels, and domain-doc layout in docs/agents/. | Use once before the first engineering flow or when switching trackers. |
| 09.01 | [check-mental-map](skills/00-09-system/09-mental-map/09.01-check-mental-map/SKILL.md) | Tests a developer's mental map of the repo. | Asks 5 multiple-choice questions grounded in docs, specs, tests, and code, then routes gaps to the mental map, the repo, or OpenCode settings. | Use to track cognitive debt or check understanding after changes. |

## 10-19 Discovery Planning

| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 11.01 | [sdd-json-spec](skills/10-19-discovery-planning/11-spec-authoring/11.01-sdd-json-spec/SKILL.md) | Produces machine-validated JSON specifications. | Writes schema-conforming requirements with stable IDs and acceptance criteria, then validates them. | Use when requirements must validate against a JSON Schema. |
| 11.02 | [sdd-yaml-spec](skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/SKILL.md) | Produces machine-validated YAML specifications. | Writes schema-conforming requirements with when/then criteria, then validates them. | Use when requirements must validate against a JSON Schema. |
| 11.03 | [to-spec](skills/10-19-discovery-planning/11-spec-authoring/11.03-to-spec/SKILL.md) | Turns the current conversation into a spec. | Synthesizes problem, solution, user stories, implementation and testing decisions, then publishes with the ready-for-agent label. | Use after grilling when multi-session work is ready to plan. |
| 12.01 | [wayfinder](skills/10-19-discovery-planning/12-wayfinding/12.01-wayfinder/SKILL.md) | Plans work too large for one agent session. | Charts a tracker map of decision tickets with native blocking, then resolves one per session. | Use for a greenfield effort or a foggy route to a destination. |
| 13.01 | [brainstorming](skills/10-19-discovery-planning/13-idea-development/13.01-brainstorming/SKILL.md) | Develops and stress-tests ideas before implementation. | Runs three shoot-down gates around construction and refinement, with structured grilling, exercises, research, and living design documents. | Use to judge whether a concept is worth pursuing and shape it before deciding what to build. |
| 13.02 | [thinking-exercise](skills/10-19-discovery-planning/13-idea-development/13.02-thinking-exercise/SKILL.md) | Finds a suitable thinking exercise through focused diagnosis. | Asks targeted questions about the current bottleneck, then selects and guides one exercise. | Use during brainstorming when the right exercise is unclear or a user asks for one. |
| 13.03 | [shoot-me-down](skills/10-19-discovery-planning/13-idea-development/13.03-shoot-me-down/SKILL.md) | Challenges whether an idea merits pursuit or should continue. | Uses stage-specific questions about the problem, existing options, solution fit, alternatives, and simplicity. | Use at brainstorming's initial, post-construction, or final gate. |
| 14.01 | [to-tickets](skills/10-19-discovery-planning/14-ticket-breakdown/14.01-to-tickets/SKILL.md) | Splits a plan or spec into buildable tickets. | Drafts tracer-bullet vertical slices with blocking edges, quizzes the user, and publishes them to the tracker. | Use after a spec when implementation spans multiple tickets. |
| 16.01 | [grilling](skills/10-19-discovery-planning/16-decision-grilling/16.01-grilling/SKILL.md) | Builds shared understanding through relentless interview. | Asks the current frontier of design questions in rounds, with recommended answers, then waits. | Use to stress-test a plan, decision, or idea. |
| 16.02 | [grill-with-docs](skills/10-19-discovery-planning/16-decision-grilling/16.02-grill-with-docs/SKILL.md) | Grills a design while leaving a documented trail. | Runs grilling plus domain modeling, producing glossary terms and ADRs as decisions crystallize. | Use for in-repo design sessions that should leave a record. |
| 16.03 | [devils-advocate](skills/10-19-discovery-planning/16-decision-grilling/16.03-devils-advocate/SKILL.md) | Stress-tests a claim with a fair counterargument. | Restates the target, gives the strongest objection with evidence, and ends with one test question. | Use when asked for a devil's advocate, counterargument, or challenge. |
| 16.04 | [grill-me](skills/10-19-discovery-planning/16-decision-grilling/16.04-grill-me/SKILL.md) | Runs a stateless design interview. | Delegates to the grilling skill without creating glossary or ADR files. | Use to sharpen a plan or design outside a working directory. |
| 17.01 | [contradiction-audit](skills/10-19-discovery-planning/17-contradiction-audit/17.01-contradiction-audit/SKILL.md) | Finds requirements that cannot all be true. | Collects claims with their conditions, tests for real conflicts, and reports evidence and impact read-only. | Use to audit, compare, or reconcile docs, specs, and policies. |
| 18.01 | [research](skills/10-19-discovery-planning/18-source-research/18.01-research/SKILL.md) | Delegates reading legwork to a background agent. | Investigates primary sources and writes one cited Markdown file in the repo. | Use for topic research, API facts, or docs gathering. |
| 19.01 | [contingency-plan](skills/10-19-discovery-planning/19-contingency-planning/19.01-contingency-plan/SKILL.md) | Prepares a practical response to disruption. | Defines observable triggers, a primary action, a fallback, and a review point. | Use for risk planning or an expected plan change. |

## 20-29 Design Architecture

| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 21.01 | [domain-modeling](skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/SKILL.md) | Keeps the project's domain language precise. | Challenges fuzzy terms, tests scenarios, updates and organizes GLOSSARY.md, audits cycles and duplicates, and offers ADRs sparingly. | Use when naming concepts or editing, auditing, or organizing a glossary or ADR. |
| 22.01 | [algorithm-design](skills/20-29-design-architecture/22-algorithms/22.01-algorithm-design/SKILL.md) | Designs algorithms before implementation. | Specifies inputs, outputs, constraints, pseudocode, correctness, complexity, and a test harness. | Use for nontrivial algorithms or performance reasoning. |
| 23.01 | [improve-codebase-architecture](skills/20-29-design-architecture/23-codebase-architecture/23.01-improve-codebase-architecture/SKILL.md) | Finds refactors that deepen shallow modules. | Scans hot spots, presents candidates in an HTML report, then grills the chosen one. | Use to improve testability and AI-navigability. |
| 24.01 | [prototype](skills/20-29-design-architecture/24-prototyping/24.01-prototype/SKILL.md) | Answers a design question with throwaway code. | Picks the logic or UI branch, builds a runnable throwaway artifact, surfaces state, and captures the answer. | Use to sanity-check a state model or logic, or explore a UI design. |

## 30-39 Implementation

<!-- AI-generated documentation (not reviewed by a human) -->
| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 31.01 | [clean-refactor](skills/30-39-implementation/31-refactoring/31.01-clean-refactor/SKILL.md) | Improves code clarity without changing behavior. | Establishes a baseline, applies small readable refactors, and verifies the same behavior. | Use for cleanup, simplification, or duplication removal. |
| 32.01 | [skeleton](skills/30-39-implementation/32-scaffolding/32.01-create-skeleton/SKILL.md) | Creates structure before behavior. | Adds files, types, signatures, and TODOs with empty or minimal implementations. | Use to agree interfaces before building a feature. |
| 32.02 | [implement-skeleton](skills/30-39-implementation/32-scaffolding/32.02-implement-skeleton/SKILL.md) | Fills an existing skeleton without reshaping it. | Implements only the stubs and TODOs, preserves signatures, and runs checks. | Use when a reviewable skeleton is ready for behavior. |
| 33.01 | [slow-down](skills/30-39-implementation/33-change-discipline/33.01-slow-down/SKILL.md) | Forces one reviewable change unit at a time. | Plans units, then gates approval, scope, harness, diff, and continuation. | Use for multi-file edits, refactors, or atomic work requests. |
| 34.01 | [implement](skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md) | Builds work from a spec or ticket. | Fetches the ticket, uses Tester's failing test, runs checks, commits, then hands review to Reviewer and fixes findings. | Use to execute a ticket or an approved spec. |

## 40-49 Testing Quality

| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 41.01 | [tdd](skills/40-49-testing-quality/41-test-design/41.01-tdd/SKILL.md) | Builds behavior test-first. | Agrees test seams, runs red-green vertical slices, and avoids implementation-coupled tests. | Use for features, bug fixes, or integration tests. |
| 42.01 | [human-review](skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md) | Prepares artifacts for human judgment. | Checks specs, code, and AI markers, then reports evidence and open decisions without editing. | Use for spec review, marker audits, or reviewer handoff. |
| 42.02 | [de-slop](skills/40-49-testing-quality/42-code-review/42.02-de-slop/SKILL.md) | Removes low-value AI-generated content. | Audits slop, gets approval, deletes or simplifies in units, and verifies each fix. | Use to clean AI-generated code or review a diff for slop. |
| 42.03 | [code-review](skills/40-49-testing-quality/42-code-review/42.03-code-review/SKILL.md) | Reviews a change on two independent axes. | Runs Standards and Spec sub-agents in parallel and reports their findings side by side. | Use to review a branch, PR, or work in progress since a fixed point. |
| 43.01 | [diagnosing-bugs](skills/40-49-testing-quality/43-debugging/43.01-diagnosing-bugs/SKILL.md) | Diagnoses hard bugs and performance regressions. | Builds a tight red-capable feedback loop, minimises the repro, ranks hypotheses, instruments, fixes, and adds a regression test. | Use when something is broken, throwing, failing, or slow. |

## 60-69 Delivery Operations

| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 61.01 | [ci-spec-gate](skills/60-69-delivery-operations/61-ci-gates/61.01-ci-spec-gate/SKILL.md) | Makes CI verify the agreed specification. | Maps requirements to tests, builds staged gates, and reports PASS, FAIL, or BLOCKED. | Use for CI design, merge readiness, or traceability checks. |
| 62.01 | [version-changelog](skills/60-69-delivery-operations/62-release-notes/62.01-version-changelog/SKILL.md) | Prepares release notes and a version recommendation. | Reviews changes, proposes a version, updates approved metadata and changelogs, and verifies. | Use for release notes, changelog updates, or version bumps. |
| 63.01 | [wizard](skills/60-69-delivery-operations/63-wizards/63.01-wizard/SKILL.md) | Guides a human through steps only they can perform. | Scopes the procedure, maps each stage, then authors and verifies a bash wizard from the template. | Use for provisioning, credentials or CI secrets, third-party dashboards, migrations, or cutovers. |

## 70-79 Documentation

| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 71.01 | [code-docs](skills/70-79-documentation/71-code-documentation/71.01-code-docs/SKILL.md) | Documents code accurately for its readers. | Writes docstrings and comments in the project's style, covering contract, constraints, and examples. | Use for functions, APIs, modules, or public interfaces. |
| 72.01 | [teach](skills/70-79-documentation/72-teaching/72.01-teach/SKILL.md) | Teaches a topic across multiple sessions. | Uses a mission, resources, lessons, references, and learning records in the current workspace. | Use to learn a skill or concept over time. |
| 73.01 | [explain-code](skills/70-79-documentation/73-code-explanation/73.01-explain-code/SKILL.md) | Explains existing code from repository evidence. | Bounds the target, traces callers and effects, and explains in layers with path:line citations. | Use to walk through a file, function, module, or flow. |
| 74.01 | [concise-docs](skills/70-79-documentation/74-document-compression/74.01-concise-docs/SKILL.md) | Shortens existing documentation while preserving standard grammar and material meaning. | Drafts a concise candidate, audits coverage with a subagent, and flags suspected source errors. | Use for grammar-preserving documentation compression. |
|  74.02 | [extreme-concise-docs](skills/70-79-documentation/74-document-compression/74.02-extreme-concise-docs/SKILL.md) | Makes existing documentation extremely concise without losing material meaning or clarity. | Allows clear fragments and shorthand, then checks coverage independently. | Use when explicitly invoking extreme compression. |
| 75.01 | [show-me](skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md) | Makes a concept or plan clear through an SVG visual. | Bounds the idea, chooses a diagram form, writes a self-contained SVG in temp, renders and inspects it, then opens it and reports the path. | Use when an explanation needs a picture or diagram. |

## 90-99 Archive Experiments

| ID | SKILL | PURPOSE | WHAT IT DOES | USE CASES |
| --- | --- | --- | --- | --- |
| 91.01 | [reread-agent-instructions](skills/90-99-archive-experiments/91-deprecated/91.01-reread-agent-instructions/SKILL.md) | Deprecated in favor of [the-fuck](skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md), which re-reads instructions as part of recovery. | Re-reads the active agent file and reports any relevant instruction changes. | Only for explicit inspection of the retired workflow. |
| 92.01 | [motivational-interviewing](skills/90-99-archive-experiments/92-experiments/92.01-motivational-interviewing/SKILL.md) | Explores a change without pressuring the user. | Asks open, reflective questions, then summarizes the user's reasons and chosen next step. | Use for decisions, mixed feelings, or habit changes. |
| 92.02 | [seven-whys](skills/90-99-archive-experiments/92-experiments/92.02-seven-whys/SKILL.md) | Guides a gentle reflective journaling exercise. | Asks up to seven why questions, each built on the previous answer, then offers a tentative summary. | Use to explore one situation, thought, choice, or goal. |
