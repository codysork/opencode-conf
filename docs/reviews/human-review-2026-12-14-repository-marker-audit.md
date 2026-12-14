---
human-review-conducted: 2026-12-14 14:57:00
---

# Human-review packet: whole-repository audit

## Review scope

- **Packet file:** `docs/reviews/human-review-2026-12-14-repository-marker-audit.md`
- **Request:** Create a new human-review packet using `42.01-human-review`; whole-repository audit.
- **Repository/worktree:** `/home/cody/.config/opencode`
- **Scope/diff base:** Current whole-repository snapshot, unchanged files included; `.git` excluded. `git status --porcelain=v1 -uall` reported a clean working tree with no staged, unstaged, or untracked paths, so there is no diff base beyond `HEAD` (`b4a63e8`). The new packet is excluded as the output. The prior packet is included as an existing artifact.
- **Applicable rules and sources:** `AGENTS.md:19-27` (review markers and human-review tag), `AGENTS.md:29-34` (specs and quality), `CLEAN_CODE.md:1-99`, `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:92-137`, and `skills/40-49-testing-quality/42-code-review/42.01-human-review/HUMAN-REVIEW-PACKET-TEMPLATE.md:46-70`. Only the root `AGENTS.md` was found.

## Summary

The snapshot contains **107 exact documentation-marker comments across 27 files**: 96 in non-review artifacts and 11 in the prior review packet. Four markers are YAML `#` comments inside frontmatter; the rest are HTML comments. No exact code markers and no valid human-review tags were found. Three research files are byte-identical duplicates under both `research/` and `docs/research/`, duplicating 22 markers. No source markers were cleared or restored. The working tree is clean. No local specs were found to validate; only the two spec-authoring schemas exist.

## Findings

| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Informational | Verified fact | At audit time, 107 exact documentation-marker comments across 27 files: 96 in non-review artifacts and 11 in the prior packet. After the approved deletion, 96 non-review markers remain across 26 files. | References below; exact-marker scans |
| Informational | Verified fact | No exact code-marker comments exist. The two phrase hits are instruction and template text, not comments. | `AGENTS.md:21`; `HUMAN-REVIEW-PACKET-TEMPLATE.md:56` |
| Informational | Verified fact | No valid human-review tags exist. The two phrase hits are format examples. | `AGENTS.md:27`; `42.01-human-review/SKILL.md:108` |
| Low | Possible risk | `research/` and `docs/research/` contain byte-identical copies of three files, duplicating 22 markers. Future edits can diverge. | `research/duties-to-skills-playbook.md`; `research/GLOSSARY.md`; `research/source-pack-and-research-protocol.md`; matching `docs/research/` files; `diff -q` |
| Low | Possible risk | Four markers are `#` comments inside YAML frontmatter, between `---` and `name:`. Whether each marks the frontmatter or the following body is unclear. | `22.01-algorithm-design/SKILL.md:1-5`; `32.01-create-skeleton/SKILL.md:1-5`; `32.02-implement-skeleton/SKILL.md:1-5`; `33.01-slow-down/SKILL.md:1-5` |
| Low | Possible risk | The prior packet states repository `/home/cody/.opencode` and reports 77 markers across 24 files; this repository is `/home/cody/.config/opencode` with 107 across 27. Its provenance and freshness are unclear. | `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:7-16` |
| Low | Possible risk | The prior packet contains 77 table rows with literal marker text. A phrase-only scan overcounts them as markers; only its 11 HTML comments are markers. | `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:54-138` |

## Specification review

Not applicable. No `spec/` directory and no `*.spec.*` files were found. Two schema files exist under the spec-authoring skills: `11.01-sdd-json-spec/spec.schema.json` and `11.02-sdd-yaml-spec/spec.schema.yaml`, but no specification instance was found to validate against either. `docs/agents/issue-tracker.md:3` states that issues and specs for this repo live as GitHub issues, so local spec review was not available without tracker access. No schema validator was run.

## Verification checks

| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Working-tree state | Identify staged, unstaged, and untracked paths. | Clean; no paths reported. | passed | Approved read-only `git status --porcelain=v1 -uall` |
| Exact HTML documentation-marker scan | Find every exact HTML-comment marker. | 96 in non-review artifacts plus 11 in the prior packet. | passed | Exact comment search; references below |
| Exact YAML-frontmatter marker scan | Find every exact `#` marker comment in frontmatter. | 4 markers across 4 files. | passed | Exact `#` comment search |
| Literal-phrase exclusion | Exclude marker text that is not a comment. | 2 non-comment hits. | passed | `AGENTS.md:21`; `HUMAN-REVIEW-PACKET-TEMPLATE.md:56` |
| Code-marker search | Find actual code-marker comments. | None. | passed | Exact code-marker search |
| Human-review-tag search | Find valid tags at file tops. | None; both hits are examples. | passed | `AGENTS.md:27`; `42.01-human-review/SKILL.md:108` |
| Duplicate research check | Compare `research/` and `docs/research/` for identical files. | Three files byte-identical. | passed | `diff -q` |
| Specification discovery | Find local specs and schemas. | No specs; two schemas. | passed | `glob` and `find` scans |
| Schema validation | Validate the two schemas with a validator. | Not run; no validator approved or executed. | not run | No command run |
| Runtime checks | Run project runtime checks if relevant. | Not run; documentation and configuration audit only. | not run | Not applicable |
| Tracker spec review | Read GitHub issues that hold specs. | Not run; no `gh` command approved or executed. | not run | `docs/agents/issue-tracker.md:3` |
| Marker boundary review | Inspect each marker's complete adjacent unit. | All 27 files inspected manually. | passed | References below |

## Review-marker audit

The in-scope set is the whole repository at `HEAD`, excluding `.git` and the new packet output. It includes unchanged files, the three duplicate files under `research/`, and the prior packet under `docs/reviews/`. All 107 exact markers are documentation markers; 103 use HTML comment syntax and 4 use YAML `#` syntax inside frontmatter. No exact code markers were found. Complete adjacent units were inspected internally. The four frontmatter markers are recorded as complete frontmatter blocks because their attachment is ambiguous. No source markers were cleared or restored by this review. The new packet is excluded from its own inventory and carries the markers required by `AGENTS.md`.

### Marked AI-content references

One row per exact marker. Ranges include the marker and its complete adjacent structural unit. All listed units are documentation. Do not treat the literal marker text in the prior packet's table as additional markers.

| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| `CLEAN_CODE.md:1-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:4-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:7-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:10-17` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:19-30` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:32-39` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:41-46` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:48-55` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:57-62` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:64-81` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:83-94` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:96-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/current-job-search-practice.md:101-124` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:1-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:10-29` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:31-46` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:48-67` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:69-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:85-106` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:108-130` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:132-171` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:173-184` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:186-194` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/duties-to-skills-playbook.md:196-213` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:8-21` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:23-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:78-124` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:125-138` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:8-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:45-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:66-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:84-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:100-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:4-12` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:13-17` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:18-27` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:28-32` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:33-48` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:49-53` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:54-138` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:139-147` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:148-154` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md:155-162` | AI-generated documentation (not reviewed by a human) | Documentation |
| `MODELS.md:16-74` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:1-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:10-29` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:31-46` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:48-67` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:69-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:85-106` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:108-130` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:132-171` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:173-184` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:186-194` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/duties-to-skills-playbook.md:196-213` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:8-21` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:23-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:78-124` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:125-138` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:8-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:45-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:66-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:84-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:100-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `RESOURCES.md:24-33` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:4-7` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:9-10` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:12-16` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:18-19` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:21-31` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:33-34` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:36-40` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:42-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:45-49` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:51-52` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:54-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/16-decision-grilling/16.03-devils-advocate/SKILL.md:6-30` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/ADR-FORMAT.md:1-48` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/GLOSSARY-FORMAT.md:1-62` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/SKILL.md:6-75` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/22-algorithms/22.01-algorithm-design/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.01-create-skeleton/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.02-implement-skeleton/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/33-change-discipline/33.01-slow-down/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md:11-12` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md:18-19` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/40-49-testing-quality/42-code-review/42.02-de-slop/SKILL.md:6-111` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:11-14` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:23-24` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:31-67` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:241-270` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:274-288` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:291-315` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:343-347` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/SKILL.md:8-9` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/SKILL.md:22-25` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/SKILL.md:56-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/73-code-explanation/73.01-explain-code/SKILL.md:6-35` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/90-99-archive-experiments/91-deprecated/91.01-reread-agent-instructions/SKILL.md:7-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/90-99-archive-experiments/92-experiments/92.01-motivational-interviewing/SKILL.md:6-31` | AI-generated documentation (not reviewed by a human) | Documentation |

## Assumptions

- `.git` metadata is excluded from the repository scan.
- Literal mentions of marker phrases are not marker comments.
- The prior packet under `docs/reviews/` is an existing artifact and is included; the new packet is excluded from its own inventory.
- Marker ranges use the marker plus the attached paragraph, list item or segment, section, or complete code block. Mid-list and frontmatter boundaries are recorded at the smallest defensible unit and flagged above.
- Missing-marker checks apply only to blocks changed in the current diff. The working tree is clean, so older unmarked blocks are treated as human-cleared and are not reported.

## Open questions and decisions

| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| Should the duplicate `research/` copies be kept, removed, or archived? | Choose the canonical copy and whether to delete the others. | `research/duties-to-skills-playbook.md`; `research/GLOSSARY.md`; `research/source-pack-and-research-protocol.md`; matching `docs/research/` files |
| Do the four YAML frontmatter markers cover the frontmatter or the following body? | Confirm intended coverage; adjust markers only if needed. | `22.01-algorithm-design/SKILL.md`; `32.01-create-skeleton/SKILL.md`; `32.02-implement-skeleton/SKILL.md`; `33.01-slow-down/SKILL.md` |
| Is the prior packet still authoritative, or is it stale from another worktree? | Confirm keep, archive, or delete. | `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md` |
| Which marked blocks have you reviewed? | Human reports exact `path:line-range` references after review. Markers remain unchanged until then. | References above |

## Changes

- Created this packet at `docs/reviews/human-review-2026-12-14-repository-marker-audit.md`.
- No reviewed artifacts were changed by this review.
- The old packet remains in place. Deleting it requires separate approval, per the user's chosen sequence.
- Checks run: read-only `git status`, `git log`, exact-marker scans, duplicate `diff -q`, and manual inspection of every marker unit.
- Checks not run: schema validation, runtime checks, and GitHub issue review via `gh`.
