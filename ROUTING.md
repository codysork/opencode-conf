<!-- AI-generated documentation (not reviewed by a human) -->
# Routing

<!-- AI-generated documentation (not reviewed by a human) -->
Source of truth for which primary agents may load each skill. `SKILL.md`
frontmatter is authoritative for invocation reach; the Invocation column must
match it. Update this file with `skill-creation`; `skill-router` reads it and
reports mismatches.

<!-- AI-generated documentation (not reviewed by a human) -->
| Skill ID | Agents | Invocation | Purpose |
| --- | --- | --- | --- |
| `00.01-ask-matt` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Routes a request to the matching skill or flow. |
| `00.02-skill-router` | Manager, Planner, Scribe, Tester, Builder, Reviewer | model | Routes the active agent to skills by ownership and invocation reach. |
| `01.01-wait-what` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Re-pitches a message that did not land. |
| `02.01-session-definition` | Manager, Scribe, Tester, Builder, Reviewer | model | Defines or revises the user-approved session definition. |
| `02.02-the-fuck` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Runs a light reset for isolated agent drift. |
| `02.03-what-in-the-actual-fuck` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Runs user-controlled recovery for persistent agent failure. |
| `02.04-session-cleanup` | Manager, Scribe, Tester, Builder, Reviewer | user | Deletes the current session definition after confirmation. |
| `02.05-follow-workflow` | Manager | user | Loads WORKFLOW.md and tracks the current Workflow step. |
| `03.01-skill-creation` | Scribe | model | Guides OpenCode skill creation and review. |
| `03.02-writing-for-agents` | Scribe | model | Writes documents that agents consume predictably. |
| `03.03-agent-creation` | Scribe | model | Creates or revises OpenCode agent profiles. |
| `04.01-handoff` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Writes a portable handoff document for another session. |
| `04.02-pickup-handoff` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Resumes work from a handoff document. |
| `04.03-to-chatbot` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Writes a handoff for a chatbot without repository access. |
| `06.01-johnny-decimal` | Manager, Scribe | model | Organizes folders and files with Johnny Decimal IDs. |
| `07.01-retro` | Manager, Planner, Scribe, Tester, Builder, Reviewer | user | Reviews a session and proposes environment improvements. |
| `08.01-setup-matt-pocock-skills` | Manager, Scribe | user | Configures a repository for the engineering skills. |
| `09.01-check-mental-map` | Manager, Reviewer | user | Quizzes a developer's mental map of the repository. |
| `11.01-sdd-json-spec` | Scribe | model | Creates and validates JSON specifications against a schema. |
| `11.02-sdd-yaml-spec` | Scribe | model | Creates and validates YAML specifications against a schema. |
| `11.03-to-spec` | Scribe | user | Turns the current conversation into a published spec. |
| `12.01-wayfinder` | Scribe | user | Charts and resolves a shared map of decision tickets. |
| `13.01-brainstorming` | Scribe | model | Develops and stress-tests ideas while recording brainstorm documents. |
| `13.02-thinking-exercise` | Planner | model | Selects and guides a thinking exercise for a bottleneck. |
| `13.03-shoot-me-down` | Planner | model | Stress-tests an idea at decision gates. |
| `14.01-to-tickets` | Scribe | user | Splits a plan or spec into buildable tickets on the tracker. |
| `16.01-grilling` | Planner | model | Interviews the user to a shared understanding in rounds. |
| `16.02-grill-with-docs` | Scribe | model | Grills a design while recording glossary terms and ADRs. |
| `16.03-devils-advocate` | Planner | model | Presents the strongest fair counterargument. |
| `16.04-grill-me` | Planner | user | Runs a stateless design interview. |
| `17.01-contradiction-audit` | Manager, Reviewer | model | Audits documents for logical contradictions. |
| `18.01-research` | Scribe | model | Researches primary sources and records a cited Markdown note. |
| `19.01-contingency-plan` | Planner | model | Prepares triggers, actions, fallbacks, and review points for disruption. |
| `21.01-domain-modeling` | Scribe | model | Sharpens the domain model, glossary, and ADRs. |
| `22.01-algorithm-design` | Planner, Builder | model | Plans and validates algorithms, correctness, complexity, and harnesses. |
| `23.01-improve-codebase-architecture` | Planner | user | Finds and grills architecture deepening opportunities. |
| `24.01-prototype` | Builder | model | Builds a throwaway prototype to answer a design question. |
| `31.01-clean-refactor` | Manager, Builder, Reviewer | model | Refactors code toward clean principles without changing behavior. |
| `32.01-create-skeleton` | Builder | model | Creates minimal code structure and interfaces without behavior. |
| `32.02-implement-skeleton` | Builder | model | Fills an existing skeleton while preserving its structure and interfaces. |
| `33.01-slow-down` | Manager, Planner, Scribe, Tester, Builder, Reviewer | model | Builds one reviewable change unit at a time with verification. |
| `34.01-implement` | Builder | user | Implements work from a spec or ticket. |
| `41.01-tdd` | Tester | model | Builds behavior tests test-first against agreed seams. |
| `42.01-human-review` | Manager, Reviewer | model | Prepares evidence-based human-review packets. |
| `42.02-de-slop` | Builder, Reviewer | model | Audits and removes low-value AI-generated code. |
| `42.03-code-review` | Reviewer | model | Reviews changes on Standards and Spec axes. |
| `43.01-diagnosing-bugs` | Reviewer | model | Diagnoses hard bugs and performance regressions. |
| `61.01-ci-spec-gate` | Manager | model | Designs, updates, or runs CI gates for spec-driven development. |
| `62.01-version-changelog` | Manager, Scribe | model | Reviews changes and prepares version metadata and changelogs. |
| `63.01-wizard` | Manager | model | Generates an interactive bash wizard for human-only steps. |
| `71.01-code-docs` | Scribe, Builder, Reviewer | model | Writes or improves code comments, API docs, and docstrings. |
| `72.01-teach` | Scribe | user | Teaches a topic across sessions in a workspace. |
| `73.01-explain-code` | Manager, Planner, Scribe, Tester, Builder, Reviewer | model | Explains existing code from repository evidence. |
| `74.01-concise-docs` | Scribe | model | Shortens documentation while preserving standard grammar and meaning. |
| `74.02-extreme-concise-docs` | Scribe | user | Compresses documentation to its shortest clear form. |
| `75.01-show-me` | Manager, Planner, Scribe, Tester, Builder, Reviewer | model | Creates an SVG diagram or schematic to explain a concept or plan. |
| `92.01-motivational-interviewing` | Planner | model | Explores a change without pressure. |
| `92.02-seven-whys` | Planner | model | Guides a reflective seven-why journaling exercise. |
