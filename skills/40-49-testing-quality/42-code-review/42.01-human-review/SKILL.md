---
name: human-review
description: Prepares human-review packets for specs and AI-generated code or documentation, surfacing marked blocks with code explanations for the human reviewer. It is used for spec reviews, marker checks, and reviewer handoffs; it makes no edits unless explicitly approved.
---

# Human Review Workflow

Support the human reviewer; never replace their judgment. Gather evidence, report
findings, and leave decisions to the reviewer. Do not edit reviewed artifacts
unless the user explicitly approves a specific change.

## 1. Establish scope and rules

- Read the project's instructions, including nested `AGENTS.md` files, before reviewing.
- Identify the artifacts in scope: spec files, the scripts and tests they describe, and any AI-generated files that carry review markers.
- Check Git status and relevant diffs. Preserve pre-existing user changes.
- Ask when the scope or the applicable review standard is unclear. Ask before running shell commands.

## 2. Build the spec review packet

For each spec, compare the contract with the code and configuration it describes:

- JSON syntax and validity against the repository's schema; report when no validator is available instead of claiming validation.
- Script path exists; invocation, arguments, environment, effects, and exit codes match the script's real behavior.
- Policy fields (network, hosts, write paths, sudo, destructive): flag any broadening and require explicit approval; flag narrow or tailored policies that contradict a script.
- Tests: commands are safe to run, and expected exit codes match observed results.
- Cross-file consistency: no duplicate, missing, or conflicting entries; schema version matches the schema.

Classify each finding as a verified conflict, a verified fact, or a possible risk.
Do not present a risk as a conflict. Cite file paths and line numbers.

## 3. Review AI-generated work and markers

- Apply the marker rules actually in force for each file, as written in its governing `AGENTS.md`; nested rules may differ.
- In every artifact in scope, including unchanged files, find comments whose text exactly matches the AI-generated marker required by that artifact's governing `AGENTS.md`. Capture the complete adjacent structural unit below each marker and its path and line range: for code, the next complete declaration with its body or standalone code block; for documentation, the next paragraph, list, table, or section attached to the marker. If the boundary is unclear, show the smallest defensible unit and flag the uncertainty.
- Check that AI-generated functions, code blocks, and documentation blocks added or changed in the current diff carry the exact required marker immediately above them, using the correct comment syntax for the file type (for example `#` in shell, `<!-- ... -->` in Markdown).
- Flag misplaced, duplicated, or stale markers. Flag a missing marker only on a block added or changed in the current diff; treat pre-existing absences as human-cleared.
- Where a file type has no comment syntax, say so; do not introduce syntax that would break the file.
- Markers may be cleared only after a human confirms review of that specific block. Never clear or restore them on the reviewer's behalf.
- **Done when:** each exact in-scope marker has a located structural unit and line range, or no exact markers were found.

**Human review tag.** Read any
`<!-- Human review conducted YYYY-MM-DD HH:MM:SS. -->` tag at the top of a file.
Validate its exact format and repository-local time. If the tag is newer than
the file's most recent agent edit, a human reviewed after that edit and cleared
the markers: do not restore them. Report a stale tag when the current diff
changes content after the tag; those changes are unreviewed.

## 4. Present findings for decision

- Summarize what was checked, group findings by severity, and list assumptions and open questions separately.
- Give repeatable verification steps with expected results. Report only checks that were actually run; never claim tests passed or a spec was implemented unless verified.
- State clearly that nothing was changed and that no approval is implied.
- Ask for a decision on each open question and wait. Approval for one file or change does not authorize another.
- Include a **Marked blocks for human review** subsection. For each located marker, show its path and line range and display the full block. Quote documentation verbatim. For code, load and follow `73.01-explain-code` for that unit; present a concise, evidence-based explanation before the verbatim code block. State clearly when no exact markers were found.
- **Done when:** every located block is shown as described above, or the packet explicitly says none were found.

## 5. Apply only approved edits

- Change only the named artifacts and only the agreed findings.
- Re-run the relevant validation and report exact results.
- Preserve recorded decisions; do not silently revisit them in later reviews.
