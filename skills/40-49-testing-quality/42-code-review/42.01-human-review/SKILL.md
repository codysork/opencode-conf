---
name: human-review
description: Prepares evidence-based review packets for specs and marked AI content, saves them in the reviewed repository's docs/reviews, and reports the path. Use for spec reviews, marker audits, and reviewer handoffs.
---

# Human Review Workflow

Prepare an evidence-based packet so a human can review in-scope specs and
marked AI-generated work. Save the complete packet as a Markdown file; report
a brief summary and exact path. The human makes review and approval decisions;
this Skill gathers evidence and reports it.

## Purpose and scope

- **Job:** Prepare a file-backed review packet that lets a human judge
  in-scope artifacts.
- **In scope:** Review specs against their schemas and described scripts,
  tests, and configuration; audit exact review markers in every artifact in the
  agreed scope, including unchanged files; report findings and references to
  marked blocks for human review.
- **Do not use when:** Reviewing a branch or change set against standards and
  its originating spec from a fixed point. Use
  [42.03-code-review](../42.03-code-review/SKILL.md) for that review.

## Invocation

- **Choice:** Model-invoked or user-invoked.
- **Reason:** The review workflow uses this Skill to prepare the final
  human-review packet; its description makes it discoverable to the agent.

## Inputs

- **Required:** The repository or worktree and the user's review request. Read
  applicable `AGENTS.md` files, relevant specs and schemas, and the sources
  those specs describe.
- **Optional or defaults:** A user-provided file list or diff base narrows the
  scope. Otherwise identify relevant artifacts from the request and current
  worktree; ask if the intended scope or review standard remains unclear.

## Outputs

- **Deliverable:** An evidence-based Markdown packet file with findings,
  marked-block references, verification status, assumptions, and open
  questions; plus a brief chat summary and the exact file path.
- **Format and destination:** Save under the reviewed repository's
  `docs/reviews/` as
  `human-review-YYYY-MM-DD-<slug>.md`. Create the directory if needed. Never
  overwrite; add a numeric suffix when the proposed name already exists.

## Action limits

- **May do:** Read and compare in-scope instructions, specs, schemas, source
  files, tests, configuration, and relevant diffs; report evidence and
  repeatable checks; create one new packet file at the standard destination.
- **Ask first:** Before any shell command. Before edits to reviewed artifacts
  or any file other than the packet, obtain approval for the exact path and
  agreed change. If the active agent lacks permission to write the packet,
  stop and report; do not broaden permissions.
- **Must not do:** Edit reviewed artifacts without approval; create additional
  output files; overwrite a packet; clear or restore review markers for a
  human; include secrets or unredacted private personal data; present a
  possible risk as a verified conflict; claim an unrun check passed; or make
  the human's review decision.
- **Enforcement:** The standing packet-output instruction does not grant tool
  access. OpenCode permissions for the active agent still govern file writes
  and shell commands.

## Workflow

1. **Establish scope and rules.** Read project instructions, including nested
   `AGENTS.md` files. Identify the specs, described scripts/tests/configuration,
   and other artifacts in scope. Check Git status and relevant diffs, preserving
   pre-existing changes. Ask before shell commands and resolve unclear scope or
   review rules.
   **Done when:** The artifact list, applicable rules, and diff context are
   known. If an ambiguity blocks that, stop and wait for the user's answer.

2. **Build the spec review packet.** For each spec, compare its contract with
   the schema and the code/configuration it describes. Check JSON syntax and
   schema validity; script paths, invocation, arguments, environment, effects,
   and exit codes; and policy fields (network, hosts, write paths, sudo,
   destructive actions). Flag broadening and require explicit approval; flag
   narrow or tailored policies that contradict a script. Check test command
   safety and expected versus observed exit codes. Check for duplicate, missing,
   or conflicting entries across files and verify schema versions. Classify
   findings as verified conflicts, verified facts, or possible risks. Cite
   paths and lines. Report when a validator or observation is unavailable;
   never claim an unrun check passed.
   **Done when:** Each spec has evidence-based findings or clearly reported
   validation limits.

3. **Audit review markers.** Apply each artifact's governing `AGENTS.md`,
   including nested rules. In every in-scope artifact, unchanged files included,
   find only comments whose text exactly matches that artifact's required
   AI-generated marker. For each exact marker, locate the complete adjacent
   structural unit and record its path and line range: the next complete code
   declaration with its body or a standalone code block; for documentation,
   the attached paragraph, list, table, or section. If boundaries are unclear,
   record the smallest defensible unit internally and flag the uncertainty in
   the findings. Check that changed blocks have the exact required marker
   immediately above them, using the file's comment syntax. Flag misplaced,
   duplicated, or stale exact markers; check for missing markers only on blocks
   added or changed in the current diff, treating older absences as
   human-cleared. If a file type has no comment syntax, report that without
   introducing breaking syntax.

   <!-- AI-generated documentation (not reviewed by a human) -->
   Read any `human-review-conducted-on: YYYY-MM-DD HH:MM:SS` entry in the YAML
   frontmatter at the top of a file. In a file that already has YAML frontmatter,
   the entry belongs inside that existing block. Validate its exact format and
   repository-local time. If it is newer than the latest agent edit, do not
   restore cleared markers. Report it as stale if the current diff changes
   content after the tag; changes after the tag are unreviewed. Mark changed
   blocks as required, but never clear or restore markers on the reviewer's
   behalf. Markers may be cleared only after a human confirms review of that
   specific block.
   **Done when:** Every exact in-scope marker has a located structural unit and
   line range, or the scan found none.

4. **Present findings and save the packet.** Summarize checks; group findings
   by severity; separate verified conflicts, verified facts, and possible
   risks; and list assumptions and open questions. Use the
   [human-review packet template](./HUMAN-REVIEW-PACKET-TEMPLATE.md) and give
   repeatable verification steps with expected results, reporting only checks
   actually run. Include a **Marked AI-content references** subsection with a
   table of each block's path and complete line range, exact marker type, and
   content type (code or documentation). Do not reproduce, quote, summarize, or
   explain marked content; inspect each complete adjacent unit internally to
   establish its reference. State when no exact markers were found and whether
   anything changed. Redact sensitive details.

   Save the complete packet as a new Markdown file under the repository's
   `docs/reviews/`, using `human-review-YYYY-MM-DD-<slug>.md`. Create the
   directory if needed; if the name exists, add a numeric suffix and never
   overwrite. Report a brief summary and exact path in chat. If the file cannot
   be written, stop and report that it was not saved; do not claim completion.
   Ask for a decision on each open question and wait.
   **Done when:** The packet file exists, its path is reported, and open
   decisions are clear.

5. **Apply separately approved edits.** The packet-file output does not
   authorize changes to reviewed artifacts. Edit only specifically named
   artifacts and agreed findings, and only when the active agent's permissions
   allow it. Re-run relevant validation and report exact results. Preserve
   decisions; do not silently revisit them in later reviews.
   **Done when:** Changes are limited to the approved scope and validation
   results are reported accurately.

## Gates

- **Check:** Identify all in-scope artifacts and their governing instructions.
  - **Pass when:** The artifact list and applicable rules are known.
  - **If it fails:** Stop and ask the user to resolve the ambiguity.
- **Check:** Obtain approval before each shell command.
  - **Pass when:** The user approves the command and active-agent permissions
    allow it.
  - **If it fails:** Skip the command and report the unrun check.
- **Check:** The packet destination is unique and the active agent can write
  one new file there.
  - **Pass when:** The packet is saved without overwriting an existing file.
  - **If it fails:** Stop and report the blocker; do not broaden permissions or
    silently fall back to chat-only output.
- **Check:** Obtain approval before any non-packet edit.
  - **Pass when:** Approval names the exact path and change, and active-agent
    permissions allow it.
  - **If it fails:** Do not edit; approval for one path or change does not
    authorize another.

## Hard stops

- **Stop when:** Scope or the applicable review rules remain unclear after
  inspection. Report the ambiguity and ask the user to resolve it.
- **Stop an action when:** Required shell or edit approval is missing, or the
  active agent's permissions deny it. Do not attempt the action; report the
  limit. Continue with read-only work only when it remains within scope.
- Stop if no reviewed-repository root can be identified or the packet file
  cannot be saved under the active agent's existing permissions.

## Completion check

- [ ] The packet covers the agreed scope and cites evidence by path and line.
- [ ] Every exact in-scope marker has a reference to its complete adjacent unit,
      or the packet says none were found.
- [ ] Check results distinguish completed, failed, and unrun checks.
- [ ] Any edits were explicitly approved, permission-allowed, and revalidated.
- [ ] Open decisions remain with the human reviewer; no approval is implied.
- [ ] The complete packet file exists at the reported path.
- [ ] The chat response contains a short summary and exact path.

## Supporting files

- [HUMAN-REVIEW-PACKET-TEMPLATE.md](./HUMAN-REVIEW-PACKET-TEMPLATE.md) — Packet template for the saved Markdown review file; the marked-content section lists references only.
