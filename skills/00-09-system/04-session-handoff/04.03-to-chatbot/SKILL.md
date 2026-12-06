---
name: to-chatbot
description: Makes a handoff from the current session for a chatbot that cannot see the repo, filesystem, or tools. Grills you about the instructions to send, then includes every loaded skill, the task-relevant AGENTS.md text, and a session summary. Use when continuing work in a chat UI.
argument-hint: "What should the chatbot do?"
disable-model-invocation: true
---

# To Chatbot

Make a **handoff** that a **chatbot** can continue from. The chatbot cannot see this repo, the filesystem, or any tool. The handoff must carry what it needs.

Use the canonical terms in the skills library root `GLOSSARY.md` (`~/.opencode/GLOSSARY.md`) and the working repo's `GLOSSARY.md`. Do not edit either; flag missing terms instead.

## Process

### 1. Grill the send

Call the Skill tool for `16.01-grilling`, scoped to the **send**: the destination and the instructions. Do not re-grill the subject.

Ask, in rounds:

- What is the chatbot's role and first task?
- What behavior rules should it follow beyond the selected `AGENTS.md` text?
- What must travel, and what must stay out?
- Can the destination accept a file upload? What is its context budget?
- What reply contract should it follow? Choose the clauses with [REPLY_CONTRACT.md](REPLY_CONTRACT.md).

Then show one approval gate: the proposed outline, loaded skills, selected `AGENTS.md` headings, artifacts, and estimated size. Done when no send decision is open and the user approves.

### 2. Inventory the context

List every skill whose full body is in this context window, whether loaded with the Skill tool or read directly. Exclude this skill. Do not add a catalog of unloaded skills.

List every `AGENTS.md` that governed the session: global, repo root, and project. List the artifacts the chatbot needs. Done when every loaded skill, `AGENTS.md` source, and artifact is accounted for.

### 3. Select AGENTS text

Keep whole headings or sections that bear on the agreed task. Copy them verbatim. Deduplicate identical passages across files. Record each passage's source path and heading. Done when every passage is traceable and the user has approved the selection at the gate.

### 4. Summarize the context window

Write a tight summary: goal; decisions and rejected options; current state; open questions; constraints; next action. Use the working repo's `GLOSSARY.md` terms. Redact secrets and personally identifiable information. Write a summary, not a transcript. Done when a fresh chatbot can continue without asking what happened.

### 5. Compose the handoff

Start with the AI review marker and an environment line: date, working directory, repo, and branch.

Use this order:

1. Role and first task
2. Instructions: send-grill answers and selected `AGENTS.md` text
3. Loaded skills: index followed by verbatim bodies
4. Artifacts: inline small decision-critical artifacts; list large ones under "Attach these"; add a compact repo snapshot
5. Session summary
6. Reply contract: choose the clauses with [REPLY_CONTRACT.md](REPLY_CONTRACT.md).

For each loaded skill, include `SKILL.md`. Include a supporting file inline when it is small and the task needs it; otherwise add it to "Attach these". Do not include the working repo's `GLOSSARY.md`; add it to "Attach these" when the destination needs the full vocabulary.

When the working directory is a git repo, make the snapshot from the branch, `git status --short`, the top-level tree, and `git diff --stat`.

Done when every loaded skill and selected passage appears once, and every artifact is inline or attached.

### 6. Fit the budget

Estimate the handoff size at about four characters per token. If it exceeds the destination budget, run a short grilling round on what to trim. Never silently drop a loaded skill or a task-relevant `AGENTS.md` passage. Done when the handoff fits or the user approves the trim.

### 7. Write and print

Write the handoff to `/tmp/opencode/to-chatbot-<slug>-<timestamp>.md`.

Then print:

- When the destination accepts uploads: a short message, "Read the attached handoff. Start with task X."
- When it does not: the full handoff in one four-backtick block.

Report the file path, size, loaded-skill count, `AGENTS.md` sources, and omissions. Done when the file exists and the printed output matches the chosen mode.

### 8. Verify

Check:

- Every loaded skill appears exactly once.
- Every selected `AGENTS.md` passage names its source.
- No secret or personally identifiable information remains.
- The AI review marker and environment line are present.
- The file and printed output agree.

Check the Reply contract:

- It states what the chatbot must write back and in what order.
- Every clause controls the reply, not the subject.
- No clause repeats or contradicts the Instructions.

Done when every check passes.
