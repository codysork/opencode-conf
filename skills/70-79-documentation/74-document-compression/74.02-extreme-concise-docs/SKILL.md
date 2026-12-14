---
name: Extreme Concise Docs
disable-model-invocation: true
description: Make existing documentation extremely concise; grammar may yield when meaning and clarity remain intact.
---

# Extreme Concise Docs

Compress existing documentation to the shortest clear form. Grammar may yield;
completeness, correctness, and clarity may not. Draft once, then use an
independent subagent comparison to find omissions and produce a safer, shorter
candidate when possible.

## Purpose and scope

- **Job:** Make existing documentation extremely concise without losing material
  meaning, correctness, or clarity.
- **In scope:** Readable documentation in any format, including specifications,
  policies, reports, READMEs, comments, and docstrings.
- **Do not use when:** Creating documentation from scratch, translating, or
  independently fact-checking. For standard-grammar concision, invoke
  `74.01-concise-docs`.

## Invocation

- **Choice:** User-invoked.
- **Reason:** Deliberately extreme compression is an explicit choice. Invoke this
  Skill by name; it does not auto-activate.

## Inputs

- **Required:** The source document, supplied as text or an exact file path.
- **Optional or defaults:** Audience, style, and format constraints. Infer these
  from the source and nearby documentation; ask only when they materially affect
  what shorthand is clear.

## Outputs

- **Deliverable:** A concise candidate and a brief coverage audit.
- **Format and destination:** Preserve the source format. Do not replace a file
  until the user approves that exact path; otherwise return the candidate in the
  response.

## Action limits

- **May do:** Read the source and applicable project instructions, draft a
  shorter version, and ask a fresh-context subagent to compare and synthesize.
- **Ask first:** Before editing any project document, name its exact path and get
  explicit approval.
- **Must not do:** Omit material meaning, silently correct claims, or let the
  subagent edit files. Do not read, print, or transmit secrets or private
  personal data. Do not change code, tests, dependencies, or unrelated
  documentation.
- **Enforcement:** These are instructions, not enforced permissions. Follow the
  active agent's permissions; no permission or policy changes are made here.

## Workflow

1. **Inspect the source.** Read the document, applicable instructions,
   conventions, and relevant context. For comments or docstrings, load
   [code-docs](../../71-code-documentation/71.01-code-docs/SKILL.md) and inspect
   the implementation. **Done when:** the target, audience, constraints, and
   usable source are clear.
2. **Inventory meaning.** Identify distinct claims, requirements, conditions,
   exceptions, dependencies, definitions, and necessary references or examples.
   **Done when:** material units and any ambiguity are recorded.
3. **Draft.** Remove repetition and expendable wording. Use fragments, omitted
   function words, compact labels, and symbols only when the intended audience
   understands them immediately. Use no fixed word-count target.
   **Done when:** the draft is as short as possible without losing a material
   unit or clarity.
4. **Request an independent pass.** Give a fresh-context subagent the original,
   draft, audience, and constraints. Ask it to inventory the original first,
   compare every material unit, flag omissions or meaning shifts, and return a
   shorter candidate only if none are introduced. The subagent must not edit
   files. **Done when:** it returns a candidate and coverage findings, or reports
   why it cannot.
5. **Verify the synthesis.** Check the subagent's candidate against the original
   and inventory. Keep the first draft if no shorter candidate preserves all
   material units. For code documentation, flag any disagreement with the
   implementation; do not silently correct it. **Done when:** every material
   unit is retained or an issue is raised for the user.
6. **Present the result.** Return the candidate and a brief audit. If the
   subagent is unavailable or inconclusive, label the draft provisional and ask
   before using a manual-review fallback. Edit a file only after exact-path
   approval. **Done when:** the user has the candidate, audit, and any unresolved
   issue or approved file edit.

## Gates

- **Coverage:** Map every material meaning unit in the original to the candidate.
  **Pass when:** no material claim, requirement, condition, exception,
  relationship, or necessary reference is omitted or altered.
  **If it fails:** Keep the candidate provisional; report the gap and ask.
- **Clarity:** Use compact wording only when the intended audience understands it
  immediately. **Pass when:** the candidate remains clear without guessing.
  **If it fails:** Restore wording; do not trade clarity for brevity.
- **Code documentation:** Compare comments and docstrings with the relevant
  implementation. **Pass when:** no discrepancy is hidden by the rewrite.
  **If it fails:** Flag it and ask before changing the claim.

## Hard stops

- Stop before reading or dispatching source known or marked to contain secrets
  or private personal data. Ask for a sanitized copy.
- Stop if the source cannot be read, or if ambiguity or contradiction would force
  a choice about meaning. Report the issue and ask the user.
- If the subagent is unavailable or inconclusive, do not claim independent
  verification. Leave the draft provisional and ask before manual review.

## Completion check

- [ ] Candidate follows the source format; any grammar compression remains clear.
- [ ] Every material meaning unit is retained or explicitly raised.
- [ ] The independent comparison and any limitations are reported accurately.
- [ ] Any file edit has exact-path approval.

## Supporting files

- [code-docs](../../71-code-documentation/71.01-code-docs/SKILL.md) — load for
  comments and docstrings; verify claims against implementation.
