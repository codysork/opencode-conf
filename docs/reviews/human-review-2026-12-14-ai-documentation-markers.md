<!-- AI-generated documentation (not reviewed by a human) -->
# Human-review packet: AI-generated documentation markers

<!-- AI-generated documentation (not reviewed by a human) -->
## Review scope

- **Packet file:** `docs/reviews/human-review-2026-12-14-ai-documentation-markers.md`
- **Request:** Whole-repository audit of AI-generated review markers.
- **Repository/worktree:** `/home/cody/.opencode`
- **Scope/diff base:** Repository artifacts present during the pre-edit scan, including unchanged files; `.git` excluded. The packet output is excluded because it was created after the audit. The worktree was clean before packet edits.
- **Applicable rules and sources:** `AGENTS.md:42-66`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:92-137`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/HUMAN-REVIEW-PACKET-TEMPLATE.md:46-70`. Only root `AGENTS.md` found.

<!-- AI-generated documentation (not reviewed by a human) -->
## Summary

Current scan found **74 exact documentation markers across 23 files**: 69 HTML comments and 5 YAML-frontmatter comments. No code markers, valid human-review tags, or deletion markers found. The worktree was clean before packet edits. No source marker was cleared or restored. Earlier checkpoint counts differ; the cause remains unverified.

<!-- AI-generated documentation (not reviewed by a human) -->
## Findings

| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Informational | Verified fact | 74 exact documentation markers found across 23 files: 69 HTML and 5 YAML-frontmatter comments. | Exact-marker scans; references below |
| Informational | Verified fact | No current changed blocks triggered the missing-marker check; the approved status command returned no changed paths before packet edits. | `git status --short && git diff --name-only && git diff --cached --name-only`; human-review `SKILL.md:100-104` |
| Low | Possible risk | Current inventory (74 markers/23 files) differs from the earlier checkpoint inventory (96/28). The earlier checkpoint also reported an unstaged change; the current worktree is clean. Cause and timing were not verified; no history command was run. | Current scans and status; prior conversation checkpoint |
| Low | Possible risk | Five exact YAML-comment markers are inside frontmatter. Ranges below cover the complete frontmatter blocks; whether those markers were intended to cover following Markdown bodies is unclear. | `agents/tester.md:2-256`; four Skill frontmatter blocks below |

<!-- AI-generated documentation (not reviewed by a human) -->
## Specification review

Not applicable. No `spec/` entries or `*.spec.*` files were found. Two schema files exist under the spec-authoring Skills, but no current specification was found to validate against them. The historical deletion of `spec/skills.spec.yaml` and disposition of its quality rules remain pending; not re-audited here.

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checks

| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Exact HTML documentation-marker scan | Find every exact HTML-comment marker. | 69 matches across 18 files. | passed | Exact comment search |
| YAML-frontmatter marker scan | Find every exact `#` marker comment. | 5 matches across 5 files. | passed | Exact `#` comment search |
| Combined marker inventory | Reconcile comment counts and paths. | 74 exact comments across 23 files. | passed | Two marker scans |
| Full marker-phrase search | Separate comments from literal mentions. | 96 phrase matches before deletion: 74 exact comments and 22 literal mentions, including 20 references in the old packet. | passed | Phrase search; old packet `:54-73`; `AGENTS.md:50`; template `:56` |
| Code-marker search | Find actual code-marker comments. | None. The only phrase hit was a literal template example. | passed | `HUMAN-REVIEW-PACKET-TEMPLATE.md:56` |
| Human-review-tag search | Find valid tags at file tops. | None. Two phrase hits are format examples. | passed | `AGENTS.md:62`; human-review `SKILL.md:108` |
| Deletion-marker search | Find actual deletion-marker comments. | None. Phrase hits are instruction text. | passed | De-slop `SKILL.md:95-96` |
| Git status and changed paths | Identify pre-existing staged, unstaged, and untracked paths. | No output; worktree clean before packet edits. | passed | Approved read-only command |
| Specification discovery | Find current specs and schemas. | No `spec/` entries or `*.spec.*` files; two authoring schemas found. | passed | `glob` scans |
| Runtime checks | Run project runtime checks if relevant. | Not run; this was a read-only documentation audit. | not run | Not applicable |
| History investigation | Explain the earlier inventory difference. | Not run; separate history-command approval was not requested. | not run | No history command run |

<!-- AI-generated documentation (not reviewed by a human) -->
## Review-marker audit

The inventory covers repository artifacts present before packet creation, unchanged files included; `.git` metadata excluded. The old review packet was present during the scan but contained no exact marker comments. The new packet is excluded from its own inventory. Complete adjacent units were inspected internally. No actual code markers, valid human-review timestamp tags, or deletion markers were found. No current diff contained changed blocks to check for missing markers.

<!-- AI-generated documentation (not reviewed by a human) -->
### Marked AI-content references

One row per exact marker. Ranges include the marker and its complete adjacent structural unit. All listed units are documentation; the five YAML ranges identify frontmatter only.

| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| `agents/tester.md:2-256` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:8-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:45-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:66-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:84-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:100-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:8-21` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:23-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:78-124` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/GLOSSARY.md:125-138` | AI-generated documentation (not reviewed by a human) | Documentation |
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
- The new packet is excluded from its own audit because it was created after the source inventory; it carries documentation markers required by `AGENTS.md`.
- The five YAML marker ranges identify complete frontmatter blocks only. Whether they also intended to cover following Markdown is unclear.
- Historical references in this packet are based on the conversation checkpoint; no commit history was inspected.

<!-- AI-generated documentation (not reviewed by a human) -->
## Open questions and decisions

| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| Which marked blocks have you reviewed? | Reply with exact `path:line-range` references. Markers remain unchanged. | The references listed above |
| Should the historical inventory discrepancy be investigated? | If yes, approve a specific read-only history command before it is run. | No file change; command approval required |
| What is the disposition of the quality rules formerly in the deleted spec? | Decide whether to preserve them elsewhere or accept their removal; this was not re-audited. | Historical `spec/skills.spec.yaml`; `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL.md`; `skills/00-09-system/03-agent-authoring/03.03-agent-creation/SKILL.md` |

<!-- AI-generated documentation (not reviewed by a human) -->
## Changes

- Deleted `docs/reviews/human-review-2026-12-14-agent-recovery-skills.md` after explicit approval.
- Created this packet at `docs/reviews/human-review-2026-12-14-ai-documentation-markers.md` after explicit approval.
- No source review markers were cleared, restored, or changed.
- No runtime checks were run. For final repository verification, switch to Manager.
