---
name: check-mental-map
description: >-
  Tests a developer's mental map of the repository with multiple-choice questions
  and routes gaps to the mental map, the repository, or AI agent settings.
disable-model-invocation: true
---

<!-- AI-generated documentation (not reviewed by a human) -->
Test a developer's mental map of the repository to track cognitive debt: the gap
between what the developer expects the repository to do and what its documentation,
specifications, tests, and code establish. Ask one multiple-choice question at a time,
score it against repository evidence, and route each gap to one of three alignments.

<!-- AI-generated documentation (not reviewed by a human) -->
## Purpose and scope

- **Job:** Surface gaps between a developer's working mental model of the repository
  and its documented or implemented behavior, then align the developer, the repository,
  or AI agent settings.
- **In scope:** The current repository, or a user-specified area. Read
  `GLOSSARY.md`/`GLOSSARY-MAP.md`, ADRs, specs, tests, and code when present.
- **Do not use when:** The goal is to learn a topic over time (`/teach`), review a
  code change (`/code-review`), or sharpen a design before implementation
  (`/grill-with-docs`). Those skills have different jobs.

<!-- AI-generated documentation (not reviewed by a human) -->
## Invocation

- **Choice:** User-invoked.
- **Reason:** This skill quizzes the developer and should not fire autonomously.

<!-- AI-generated documentation (not reviewed by a human) -->
## Inputs

- **Required:** The repository to check; default to the current working directory.
  The developer's answers are required as the session proceeds.
- **Optional or defaults:** A focus area, topic, source layer, or question count.
  A path for saving the report.

<!-- AI-generated documentation (not reviewed by a human) -->
## Outputs

- **Deliverable:** A quiz session and a report of questions, evidence, gaps, selected
  remediation branches, and status.
- **Format and destination:** Report in the conversation. Save Markdown to a
  user-approved path only when the developer asks to track results over time.

<!-- AI-generated documentation (not reviewed by a human) -->
## Action limits

- **May do:** Read repository files; build and ask multiple-choice questions; cite
  evidence; recommend one remediation branch; inspect OpenCode settings when
  diagnosing an AI alignment gap.
- **Ask first:** Any edit to repository files or OpenCode settings; the exact path
  for a saved report; any rewrite that changes meaning.
- **Must not do:** Reveal the correct answer before the developer answers; score a
  question when repository sources conflict; edit files or settings without explicit
  approval for each exact path; invent intended behavior.
- **Enforcement:** These limits are instructional except where OpenCode permissions
  enforce them. Check effective permissions before claiming a limit is enforced.

<!-- AI-generated documentation (not reviewed by a human) -->
## Workflow

1. **Ground the repository map.** Read the repository instructions and available
   sources: `GLOSSARY.md` or `GLOSSARY-MAP.md`, ADRs, specs, tests, and code. Infer
   the spec and decision locations from the project when they are not standard. Note
   missing layers and select the scope. **Done when:** the source inventory and
   candidate facts have file and line citations.

2. **Build the question set.** Default to 5 questions spanning available source
   layers and distinct repository areas. Give each question one unambiguous answer,
   3–5 answer options plus `I don't know`, plausible distractors, and source
   citations. Vary the correct option position. Score only when every source that
   addresses the fact agrees. If sources disagree, exclude the fact from scoring and
   record it as repo drift. If fewer than 5 valid questions exist, use those
   available; if none exist, stop and report why. **Done when:** up to 5 source-backed
   questions are ready and conflicts are listed separately.

3. **Ask one question at a time.** Present one question and its options without a
   recommended answer, evidence, or hints, and wait for the developer's answer. Ask
   the developer to answer from memory. **Done when:** the developer has answered;
   only then continue.

4. **Reveal and score.** Show the developer's answer, the correct answer, a concise
   explanation, and evidence with file and line citations. Mark the result correct,
   incorrect, or unknown. For incorrect or unknown answers, record a gap finding.
   **Done when:** the result and evidence are recorded for the question.

5. **Choose a remediation branch.** For each incorrect or unknown answer, recommend
   exactly one branch and ask the developer to confirm or override it:

   - **Update mental map:** Explain the repository truth with citations.
   - **Update repository:** Confirm the developer's answer reflects intended behavior,
     then plan changes in order: GLOSSARY/ADRs, specs, tests, code.
   - **Align AI agent:** Diagnose whether user-global or repository-local OpenCode
     instructions or settings caused or preserve the gap. Name the exact paths and
     the behavior and permission effects.

   If repository sources conflict, ask which source reflects intended behavior before
   planning an edit. Do not edit yet. **Done when:** the developer confirms a branch
   or defers, and the intended state is explicit.

6. **Execute approved remediation.** Keep the quiz loop separate from `/grill-with-docs`,
   which is a design interview that recommends answers. For a mental-map update, give
   a short corrected summary. For a repository update, require explicit approval for
   each exact path; load `21.01-domain-modeling` before editing `GLOSSARY.md` or ADRs
   and follow its formats and audit rules; propagate intent in the order above. If the
   intended behavior is still unclear, stop and ask or hand off to `/grill-with-docs`.
   For an AI-agent alignment, inspect user-global settings such as
   `~/.config/opencode` and repository-local settings such as `AGENTS.md` and
   `.opencode/`. Explain behavior and permission effects before each edit, get
   explicit approval for each exact path, and treat plugins, hooks, tools, and
   executable configuration as high-risk. Never broaden permissions as an unneeded
   side effect. Follow the target repository's review-marker rules. **Done when:**
   approved changes are applied and verified with available checks, or the branch is
   deferred and recorded.

7. **Report and optionally persist.** Report each question, the developer's answer,
   the correct answer and evidence, the gap, the selected branch, and status. Include
   unresolved repo drift and limits such as unavailable sources. If the developer
   asks to track results over time, get approval for one exact report path and save
   the Markdown report there. **Done when:** the report is delivered and any optional
   file is saved only at the approved path.

<!-- AI-generated documentation (not reviewed by a human) -->
## Gates

- **Check:** A question has one unambiguous answer supported by agreeing sources.
  - **Pass when:** the correct answer and citations are confirmed.
  - **If it fails:** drop the question and record the disagreement as repo drift.
- **Check:** The developer answered before evidence was shown.
  - **Pass when:** the developer's choice is received before any answer evidence.
  - **If it fails:** do not score that question; replace it and record the invalid run.
- **Check:** Every file or setting edit has explicit approval for its exact path.
  - **Pass when:** approval names the path and the intended change.
  - **If it fails:** stop and ask before editing.
- **Check:** A global or repository OpenCode setting change names its behavior and
  permission effects.
  - **Pass when:** the effects and exact path are approved.
  - **If it fails:** do not edit.

<!-- AI-generated documentation (not reviewed by a human) -->
## Hard stops

- **Stop when:** no usable source-backed questions can be built. Report missing or
  conflicting sources and stop.
- **Stop when:** an edit would require inventing intent that neither sources nor the
  developer establish. Record the open decision and ask; do not guess.
- **Stop when:** sources conflict and the developer has not chosen the intended
  behavior. Record unresolved drift; do not edit.
- **Stop when:** an OpenCode setting change cannot be approved, verified, or kept
  within existing permissions. Explain the risk and stop.

<!-- AI-generated documentation (not reviewed by a human) -->
## Completion check

- [ ] Every question, answer, evidence citation, and remediation branch is reported
  accurately.
- [ ] Every incorrect or unknown answer has a confirmed branch or is recorded as
  deferred.
- [ ] Every edit was limited to an explicitly approved path.
- [ ] Any saved report is at the approved path; no standard tracking file was created
  automatically.
- [ ] Unrun checks and limitations are stated.

<!-- AI-generated documentation (not reviewed by a human) -->
## Supporting files

Not applicable.
