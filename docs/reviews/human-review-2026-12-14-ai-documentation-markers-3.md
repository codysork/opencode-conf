<!-- AI-generated documentation (not reviewed by a human) -->
# Human-review packet: AI-generated documentation markers

<!-- AI-generated documentation (not reviewed by a human) -->
## Review scope

- **Packet file:** `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md`
- **Request:** Whole-repository audit of AI-generated review markers.
- **Repository/worktree:** `/home/cody/.opencode`
- **Scope/diff base:** Current whole-repository source snapshot, unchanged files included; `.git` excluded. This packet is excluded as the output. The latest status check reported `GLOSSARY-MAP.md` untracked, the prior packet path deleted, and the previous numbered packet untracked; no other paths were reported.
- **Applicable rules and sources:** `AGENTS.md:44-68`; `CLEAN_CODE.md:1-99`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:92-137`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/HUMAN-REVIEW-PACKET-TEMPLATE.md:46-70`. Only root `AGENTS.md` found.

<!-- AI-generated documentation (not reviewed by a human) -->
## Summary

Current source scan found **77 exact documentation markers across 24 files**: 73 HTML comments and 4 YAML-frontmatter comments. This packet contains 11 additional exact comments and is excluded from its own inventory. No code markers, valid human-review tags, or deletion markers found. No source marker was cleared or restored by this review. The earlier inventory difference remains unresolved, as requested.

<!-- AI-generated documentation (not reviewed by a human) -->
## Findings

| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Informational | Verified fact | 77 exact source markers found across 24 files: 73 HTML and 4 YAML-frontmatter comments. | Exact-marker scans; references below |
| Informational | Verified fact | `GLOSSARY-MAP.md` is untracked and contains three marked documentation units; all three are included below. | `GLOSSARY-MAP.md:1-13`; latest status command |
| Low | Possible risk | Current source inventory (77 markers/24 files) differs from the earlier checkpoint inventory (96/28). The cause and timing remain unverified; the user chose to leave the discrepancy unresolved. | Current scans; prior conversation checkpoint |
| Low | Possible risk | Four exact YAML-comment markers are inside frontmatter. Ranges below cover the complete frontmatter blocks; whether those markers were intended to cover following Markdown bodies is unclear. | Four Skill frontmatter blocks below |

<!-- AI-generated documentation (not reviewed by a human) -->
## Specification review

Not applicable. No `spec/` entries or `*.spec.*` files were found. Two schema files exist under the spec-authoring Skills, but no current specification was found to validate against them. The historical deletion of `spec/skills.spec.yaml` was not re-audited. The user accepts removal of its quality rules; no preservation action was requested.

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checks

| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Exact HTML documentation-marker scan | Find every exact HTML-comment marker in source artifacts. | 84 matches in the pre-replacement repository scan: 73 source comments across 20 files and 11 comments in the previous packet. | passed | Exact comment search; previous packet had 11 comments |
| YAML-frontmatter marker scan | Find every exact `#` marker comment. | 4 matches across 4 files. | passed | Exact `#` comment search |
| Combined source-marker inventory | Reconcile source-comment counts and paths, excluding packet output. | 77 exact comments across 24 files. | passed | HTML and YAML marker scans; references below |
| Code-marker search | Find actual code-marker comments. | None. The only phrase hit was a literal template example. | passed | `HUMAN-REVIEW-PACKET-TEMPLATE.md:56` |
| Human-review-tag search | Find valid tags at file tops. | None. Two phrase hits are format examples. | passed | `AGENTS.md:64`; human-review `SKILL.md:108` |
| Deletion-marker search | Find actual deletion-marker comments. | None. Phrase hits are instruction text. | passed | De-slop `SKILL.md:95-96` |
| Git status and changed paths | Identify staged, unstaged, and untracked paths. | Prior packet deleted; `GLOSSARY-MAP.md` and the previous packet were untracked. No other paths reported. | passed | Approved read-only command |
| Specification discovery | Find current specs and schemas. | No `spec/` entries or `*.spec.*` files; two authoring schemas found. | passed | `glob` scans |
| Runtime checks | Run project runtime checks if relevant. | Not run; this was a read-only documentation audit. | not run | Not applicable |
| History investigation | Explain the earlier inventory difference. | Not run; the user chose to leave it unresolved. | not run | No history command run |

<!-- AI-generated documentation (not reviewed by a human) -->
## Review-marker audit

The inventory covers repository source artifacts at the latest marker scan, unchanged files included; `.git` metadata excluded. It includes the moved `docs/research/` files, `CLEAN_CODE.md`, and untracked `GLOSSARY-MAP.md`; the packet itself is excluded and contains 11 exact documentation comments. Complete adjacent units were inspected internally. No actual code markers, valid human-review timestamp tags, or deletion markers were found. The four YAML ranges identify frontmatter only. No source review markers were cleared or restored by this review.

<!-- AI-generated documentation (not reviewed by a human) -->
### Marked AI-content references

One row per exact marker. Ranges include the marker and its complete adjacent structural unit. All listed units are documentation; the four YAML ranges identify frontmatter only.

| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| `CLEAN_CODE.md:1-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:8-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:45-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:66-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:84-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:100-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:8-21` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:23-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:78-124` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:125-138` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `GLOSSARY-MAP.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY-MAP.md:4-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY-MAP.md:10-13` | AI-generated documentation (not reviewed by a human) | Documentation |
| `MODELS.md:16-73` | AI-generated documentation (not reviewed by a human) | Documentation |
| `RESOURCES.md:24-32` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL_EXAMPLES.md:54-58` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/16-decision-grilling/16.03-devils-advocate/SKILL.md:6-30` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/SKILL.md:6-75` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/GLOSSARY-FORMAT.md:1-62` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/ADR-FORMAT.md:1-48` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/22-algorithms/22.01-algorithm-design/SKILL.md:2-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.01-create-skeleton/SKILL.md:2-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.02-implement-skeleton/SKILL.md:2-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/33-change-discipline/33.01-slow-down/SKILL.md:2-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md:11-12` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md:18-19` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/40-49-testing-quality/42-code-review/42.02-de-slop/SKILL.md:6-111` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/SKILL.md:8-9` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/SKILL.md:22-25` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/SKILL.md:56-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:11-14` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:23-24` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:31-67` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:241-270` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:274-288` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:291-315` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/72-teaching/72.01-teach/LESSON-HTML-FORMAT.md:343-347` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/73-code-explanation/73.01-explain-code/SKILL.md:6-35` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/90-99-archive-experiments/91-deprecated/91.01-reread-agent-instructions/SKILL.md:7-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/90-99-archive-experiments/92-experiments/92.01-motivational-interviewing/SKILL.md:6-31` | AI-generated documentation (not reviewed by a human) | Documentation |

<!-- AI-generated documentation (not reviewed by a human) -->
## Assumptions

- `.git` metadata is excluded from the repository scan.
- Literal mentions of marker phrases are not marker comments.
- The packet is excluded from its own source inventory and carries 11 documentation markers required by `AGENTS.md`.
- The four YAML marker ranges identify complete frontmatter blocks only. Whether they also intended to cover following Markdown is unclear.
- The historical inventory difference remains unresolved at the user's request; no commit history was inspected.

<!-- AI-generated documentation (not reviewed by a human) -->
## Open questions and decisions

| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| Which marked blocks have you reviewed? | User reports none yet. Send exact `path:line-range` references after review. Markers remain unchanged. | The references listed above |

<!-- AI-generated documentation (not reviewed by a human) -->
## Changes

- Deleted the prior review packets after explicit approval.
- Created this corrected packet at `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md` after explicit approval.
- Recorded user decisions: none of the listed blocks reviewed yet; leave the historical count discrepancy unresolved; accept removal of the deleted spec's quality rules.
- No source review markers were cleared, restored, or changed.
- No runtime checks were run. For final repository verification, switch to Manager.
