<!-- AI-generated documentation (not reviewed by a human) -->
# Human-review packet: whole-repository marker audit

<!-- AI-generated documentation (not reviewed by a human) -->
## Review scope

<!-- AI-generated documentation (not reviewed by a human) -->
- **Packet file:** `docs/reviews/human-review-2026-12-15-repository-marker-audit.md`
- **Request:** Update the human-review packet using `42.01-human-review`; new whole-repository packet for the current snapshot.
- **Repository/worktree:** `/home/cody/.config/opencode`
- **Scope/diff base:** Whole repository at `HEAD` (`785f150`), excluding `.git`. `git status --porcelain=v1 -uall` reported a clean working tree with no staged, unstaged, or untracked paths, so there is no working-tree diff base. The new packet is excluded from its own inventory. The existing 2026-12-14 packet is included as an existing artifact.
- **Applicable rules and sources:** `AGENTS.md:19-25` (session start), `AGENTS.md:27-47` (review markers and human-review tag), `AGENTS.md:49-54` (specs and quality), `CLEAN_CODE.md:1-99`, `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:92-137`, and `skills/40-49-testing-quality/42-code-review/42.01-human-review/HUMAN-REVIEW-PACKET-TEMPLATE.md:46-70`. Only the root `AGENTS.md` was found.

<!-- AI-generated documentation (not reviewed by a human) -->
## Summary

<!-- AI-generated documentation (not reviewed by a human) -->
The snapshot contains **204 exact marker comments across 46 files**: 192 documentation markers (188 HTML comments and 4 YAML `#` comments inside frontmatter) and 12 code markers (11 YAML `#` comments and 1 JSONC `//` comment). The 2026-12-14 packet contributes no exact markers; its table rows contain literal marker phrases only, and its line-2 `human-review-conducted` key is not a valid human-review tag. No valid human-review tags were found. Three research files remain byte-identical duplicates under both `research/` and `docs/research/`, duplicating 22 markers. No reviewed artifacts were changed. No local spec instances were found to validate; only the two spec-authoring schemas exist.

<!-- AI-generated documentation (not reviewed by a human) -->
## Findings

<!-- AI-generated documentation (not reviewed by a human) -->
| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Informational | Verified fact | 204 exact marker comments across 46 files: 192 documentation markers (188 HTML, 4 YAML `#` in frontmatter) and 12 code markers (11 YAML `#`, 1 JSONC `//`). | References below; exact-marker scans |
| Informational | Verified fact | No exact HTML code-marker comments exist. Code markers use YAML `#` (6 at line 2 of agent frontmatter, 5 inside permission lists) and JSONC `//` (1). | `agents/planner.md:2`; `agents/reviewer.md:2,40`; `agents/council-one.md:2`; `agents/council-two.md:2`; `agents/council-three.md:2`; `agents/synthesizer.md:2`; `agents/builder.md:117`; `agents/manager.md:24`; `agents/scribe.md:42`; `agents/tester.md:249`; `opencode.jsonc:6` |
| Low | Verified conflict | The 2026-12-14 packet uses `human-review-conducted:` instead of the required `human-review-conducted-on:` key, so it is not a valid human-review tag. | `docs/reviews/human-review-2026-12-14-repository-marker-audit.md:1-3`; `AGENTS.md:35-47` |
| Low | Possible risk | Six agent profiles have a `# AI-generated code` comment inside YAML frontmatter between `---` and `description`; whether it marks the entire frontmatter block or the following key is unclear. Reviewer also has a second code marker inside the same frontmatter block. Ranges record the full frontmatter block for line-2 markers and the permission item for the mid-frontmatter markers. | `agents/planner.md:1-82`; `agents/reviewer.md:1-74,40-43`; `agents/council-one.md:1-29`; `agents/council-two.md:1-29`; `agents/council-three.md:1-29`; `agents/synthesizer.md:1-28` |
| Low | Possible risk | Four YAML frontmatter `#` documentation markers sit at line 2 between `---` and `name:`; whether each marks the frontmatter or the following body is unclear. Ranges record complete frontmatter blocks. | `skills/20-29-design-architecture/22-algorithms/22.01-algorithm-design/SKILL.md:1-5`; `skills/30-39-implementation/32-scaffolding/32.01-create-skeleton/SKILL.md:1-5`; `skills/30-39-implementation/32-scaffolding/32.02-implement-skeleton/SKILL.md:1-5`; `skills/30-39-implementation/33-change-discipline/33.01-slow-down/SKILL.md:1-5` |
| Low | Possible risk | `research/` and `docs/research/` contain byte-identical copies of three files, duplicating 22 markers. Future edits can diverge. | `research/duties-to-skills-playbook.md`; `research/GLOSSARY.md`; `research/source-pack-and-research-protocol.md`; matching `docs/research/` files; `diff -q` |
| Low | Possible risk | The 2026-12-14 packet's reference table is stale for the current snapshot: it lists rows for the deleted `docs/reviews/human-review-2026-12-14-ai-documentation-markers-3.md`, deleted `MODELS.md`, and `SKILL_EXAMPLES.md` markers that are no longer present; its AGENTS.md line citations also no longer match current sections. | `docs/reviews/human-review-2026-12-14-repository-marker-audit.md:13,98-109,133-144`; `AGENTS.md:19-54`; current exact-marker scan |

<!-- AI-generated documentation (not reviewed by a human) -->
## Specification review

<!-- AI-generated documentation (not reviewed by a human) -->
Not applicable. No `spec/` directory and no `*.spec.*` files were found. Two schema files exist under the spec-authoring skills: `skills/10-19-discovery-planning/11-spec-authoring/11.01-sdd-json-spec/spec.schema.json` and `skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/spec.schema.yaml`, but no specification instance was found to validate against either. `docs/agents/issue-tracker.md:3` states that issues and specs for this repo live as GitHub issues, so local spec review was not available without tracker access. No schema validator was run.

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checks

<!-- AI-generated documentation (not reviewed by a human) -->
| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Working-tree state | Identify staged, unstaged, and untracked paths. | Clean; HEAD `785f150` on `review`; no paths reported. | passed | `git status --porcelain=v1 -uall`; `git rev-parse --short HEAD` |
| Exact HTML documentation-marker scan | Find every indented or column-1 exact HTML-comment documentation marker. | 188 markers across marker-bearing files, including one indented marker. | passed | Exact comment search; references below |
| Exact YAML-frontmatter documentation-marker scan | Find every exact `#` documentation marker. | 4 markers across 4 files. | passed | Exact `#` comment search |
| Exact code-marker scan | Find every exact `#` or `//` code marker comment. | 11 YAML `#` markers and 1 JSONC `//` marker; 0 HTML code markers. | passed | Exact comment searches; references below |
| Literal-phrase exclusion | Exclude marker text in prose, templates, and packet tables from the marker inventory. | Existing packet table rows, `AGENTS.md:29-30`, and `HUMAN-REVIEW-PACKET-TEMPLATE.md:56` are literal mentions, not markers. | passed | Exact comment searches; `AGENTS.md:29-30`; `HUMAN-REVIEW-PACKET-TEMPLATE.md:56`; `docs/reviews/human-review-2026-12-14-repository-marker-audit.md:62-168` |
| Human-review-tag search | Find valid `human-review-conducted-on: YYYY-MM-DD HH:MM:SS` frontmatter tags. | None; only the invalid 2026-12-14 key and format examples exist. | passed | `docs/reviews/human-review-2026-12-14-repository-marker-audit.md:1-3`; `AGENTS.md:39`; `42.01-human-review/SKILL.md:108` |
| Duplicate research check | Compare `research/` and `docs/research/` for identical files. | Three files byte-identical. | passed | `diff -q` |
| Specification discovery | Find local specs and schemas. | No specs; two schemas. | passed | `find` scan; `11.01-sdd-json-spec/spec.schema.json`; `11.02-sdd-yaml-spec/spec.schema.yaml` |
| Schema validation | Validate the two schemas with a validator. | Not run; no validator approved or executed. | not run | No command run |
| Runtime checks | Run project runtime checks if relevant. | Not run; documentation and configuration audit only. | not run | Not applicable |
| Tracker spec review | Read GitHub issues that hold specs. | Not run; no `gh` command approved or executed. | not run | `docs/agents/issue-tracker.md:3` |
| Marker boundary review | Inspect each marker's complete adjacent unit. | All 46 marker-bearing files inspected manually. | passed | References below |

<!-- AI-generated documentation (not reviewed by a human) -->
## Review-marker audit

<!-- AI-generated documentation (not reviewed by a human) -->
The in-scope set is the whole repository at `HEAD`, excluding `.git` and the new packet output. It includes unchanged files, the three duplicate files under `research/`, and the existing 2026-12-14 packet under `docs/reviews/`. All 204 exact markers were located: 188 HTML documentation comments (including one indented comment at `42.01-human-review/SKILL.md:107`), 4 YAML `#` documentation comments in frontmatter, 11 YAML `#` code comments, and 1 JSONC `//` code comment. Complete adjacent units were inspected internally. Frontmatter markers are recorded as complete frontmatter blocks because their attachment is ambiguous. No source markers were cleared or restored by this review. The new packet is excluded from its own inventory and carries the markers required by `AGENTS.md`.

<!-- AI-generated documentation (not reviewed by a human) -->
### Marked AI-content references

<!-- AI-generated documentation (not reviewed by a human) -->
One row per exact marker. Ranges include the marker and its complete adjacent structural unit. Do not treat literal marker text in the existing packet's table as additional markers.

<!-- AI-generated documentation (not reviewed by a human) -->
| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| `AGENTS.md:19-25` | AI-generated documentation (not reviewed by a human) | Documentation |
| `CLEAN_CODE.md:1-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:35-39` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:41-46` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:51-54` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:56-60` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:62-67` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:74-78` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:80-85` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:206-207` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:209-213` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:413-418` | AI-generated documentation (not reviewed by a human) | Documentation |
| `README.md:22-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `README.md:47-63` | AI-generated documentation (not reviewed by a human) | Documentation |
| `README.md:122-132` | AI-generated documentation (not reviewed by a human) | Documentation |
| `RESOURCES.md:24-33` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/builder.md:117-120` | AI-generated code (unreviewed by a human) | Code |
| `agents/builder.md:155-162` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-one.md:1-29` | AI-generated code (unreviewed by a human) | Code |
| `agents/council-one.md:31-32` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-one.md:34-37` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-one.md:41-49` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-one.md:53-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-one.md:61-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-three.md:1-29` | AI-generated code (unreviewed by a human) | Code |
| `agents/council-three.md:31-32` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-three.md:34-37` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-three.md:41-49` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-three.md:53-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-three.md:61-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-two.md:1-29` | AI-generated code (unreviewed by a human) | Code |
| `agents/council-two.md:31-32` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-two.md:34-37` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-two.md:41-49` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-two.md:53-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/council-two.md:61-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:24-27` | AI-generated code (unreviewed by a human) | Code |
| `agents/manager.md:85-132` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:161-175` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:177-196` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:198-207` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:221-254` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:1-82` | AI-generated code (unreviewed by a human) | Code |
| `agents/planner.md:84-85` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:87-91` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:95-107` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:111-119` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:123-128` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:130-148` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:150-152` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:156-161` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:165-169` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:1-74` | AI-generated code (unreviewed by a human) | Code |
| `agents/reviewer.md:40-43` | AI-generated code (unreviewed by a human) | Code |
| `agents/reviewer.md:76-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:79-84` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:88-103` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:107-113` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:117-131` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:135-142` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:146-151` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:155-160` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/reviewer.md:164-173` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/scribe.md:42-45` | AI-generated code (unreviewed by a human) | Code |
| `agents/synthesizer.md:1-28` | AI-generated code (unreviewed by a human) | Code |
| `agents/synthesizer.md:30-31` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:33-36` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:40-47` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:51-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:61-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:68-71` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/tester.md:249-252` | AI-generated code (unreviewed by a human) | Code |
| `docs/adr/0001-model-council-agent-workflow.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:4-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:10-17` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:21-48` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:52-62` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:66-75` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:4-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:10-16` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:20-40` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:44-53` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:57-64` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `docs/research/opencode-go-models.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/opencode-go-models.md:4-9` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/opencode-go-models.md:13-32` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/opencode-go-models.md:36-41` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/opencode-go-models.md:43-48` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/opencode-go-models.md:52-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/opencode-go-models.md:61-68` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:8-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:45-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:66-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:84-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/source-pack-and-research-protocol.md:100-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `opencode.jsonc:6-7` | AI-generated code (unreviewed by a human) | Code |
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
| `skills/00-09-system/02-agent-instructions/02.01-session-definition/SKILL.md:6-181` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:14-24` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:32-41` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:50-63` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:65-84` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:86-97` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:99-106` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:108-113` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:34-47` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:49-67` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:79-100` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:102-149` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:151-176` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:178-192` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:194-201` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/16-decision-grilling/16.03-devils-advocate/SKILL.md:6-30` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/ADR-FORMAT.md:1-48` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/GLOSSARY-FORMAT.md:1-62` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/21-domain-modeling/21.01-domain-modeling/SKILL.md:6-75` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/22-algorithms/22.01-algorithm-design/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.01-create-skeleton/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.02-implement-skeleton/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/33-change-discipline/33.01-slow-down/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:107-116` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:11-16` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:18-29` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:31-36` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:38-46` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:48-59` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:61-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:79-106` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:108-128` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:130-141` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:143-153` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/SKILL.md:155-160` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/VISUAL-GUIDE.md:1-7` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/VISUAL-GUIDE.md:9-14` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/VISUAL-GUIDE.md:16-41` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/VISUAL-GUIDE.md:43-70` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/VISUAL-GUIDE.md:72-95` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/70-79-documentation/75-visual-explanation/75.01-show-me/VISUAL-GUIDE.md:97-119` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/90-99-archive-experiments/91-deprecated/91.01-reread-agent-instructions/SKILL.md:7-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/90-99-archive-experiments/92-experiments/92.01-motivational-interviewing/SKILL.md:6-31` | AI-generated documentation (not reviewed by a human) | Documentation |

<!-- AI-generated documentation (not reviewed by a human) -->
## Assumptions

<!-- AI-generated documentation (not reviewed by a human) -->
- `.git` metadata is excluded from the repository scan.
- Literal mentions of marker phrases are not marker comments.
- The existing 2026-12-14 packet under `docs/reviews/` is an existing artifact and is included; the new packet is excluded from its own inventory.
- Marker ranges use the marker plus the attached paragraph, list item or segment, table, section, or complete code block. Mid-list and frontmatter boundaries are recorded at the smallest defensible unit and flagged above.
- The indented marker at `42.01-human-review/SKILL.md:107` is an actual HTML comment marker attached to the paragraph at lines 108-116.
- Missing-marker checks apply only to blocks changed in the current diff. The working tree is clean, so older or unmarked blocks, including unmarked files such as `74.01-concise-docs/SKILL.md` and `74.02-extreme-concise-docs/SKILL.md`, are treated as human-cleared and are not reported.

<!-- AI-generated documentation (not reviewed by a human) -->
## Open questions and decisions

<!-- AI-generated documentation (not reviewed by a human) -->
| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| Should the existing 2026-12-14 packet's invalid tag key and stale references be corrected or left as a historical snapshot? | Decide whether to edit or archive the old packet. | `docs/reviews/human-review-2026-12-14-repository-marker-audit.md` |
| Do the frontmatter code and documentation markers cover the whole frontmatter or the following key/body? | Confirm intended coverage; adjust markers only if needed. | `agents/planner.md`; `agents/reviewer.md`; `agents/council-one.md`; `agents/council-two.md`; `agents/council-three.md`; `agents/synthesizer.md`; `22.01-algorithm-design/SKILL.md`; `32.01-create-skeleton/SKILL.md`; `32.02-implement-skeleton/SKILL.md`; `33.01-slow-down/SKILL.md` |
| Should the duplicate `research/` copies be kept, removed, or archived? | Choose the canonical copy and whether to delete the others. | `research/duties-to-skills-playbook.md`; `research/GLOSSARY.md`; `research/source-pack-and-research-protocol.md`; matching `docs/research/` files |
| Which marked blocks have you reviewed? | Human reports exact `path:line-range` references after review. Markers remain unchanged until then. | References above |

<!-- AI-generated documentation (not reviewed by a human) -->
## Changes

<!-- AI-generated documentation (not reviewed by a human) -->
- Created this packet at `docs/reviews/human-review-2026-12-15-repository-marker-audit.md`.
- No reviewed artifacts were changed by this review.
- The existing 2026-12-14 packet remains in place.
- Checks run: read-only `git status`, `git rev-parse`, `git ls-files`, `find`, exact-marker scans, duplicate `diff -q`, and manual inspection of every marker unit.
- Checks not run: schema validation, runtime checks, and GitHub issue review via `gh`.
