<!-- AI-generated documentation (not reviewed by a human) -->
# Human-review packet: Step 0 repository readiness

<!-- AI-generated documentation (not reviewed by a human) -->
## Review scope

<!-- AI-generated documentation (not reviewed by a human) -->
- **Packet file:** `docs/reviews/human-review-2026-12-17-step-0-readiness.md`
- **Request:** Proceed with human review (Step 0) to get the repository clean and ready; create a new human-review packet.
- **Repository/worktree:** `/home/cody/.config/opencode`
- **Scope/diff base:** Whole repository at `HEAD` (`b4018e2`) on branch `review`, excluding `.git` and the new packet. `git status --short --branch` reported a clean working tree in sync with `origin/review`, so there is no working-tree diff base. Existing packets under `docs/reviews/`, including the 2026-12-16 follow-up packet, count as existing artifacts.
- **Applicable rules and sources:** `AGENTS.md` (review markers and human-review tag at lines 26-46; specs and code quality at lines 48-53), `CLEAN_CODE.md`, `WORKFLOW.md:15-56,113-140`, `ROUTING.md`, and `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:13-30,92-137`. Only the root `AGENTS.md` exists.

<!-- AI-generated documentation (not reviewed by a human) -->
## Summary

<!-- AI-generated documentation (not reviewed by a human) -->
The snapshot contains **246 exact marker comments across 51 files**: 238 documentation markers (233 HTML comments and 5 YAML `#` comments) and 8 code markers (7 `#` comments and 1 JSONC `//` comment). Relative to the previous 2026-12-16 follow-up snapshot (175 markers across 38 files), 72 markers were added (50 in new or changed routing documentation and 22 in the prior packet, which now counts as an existing artifact), one prior marker in `02.01-session-definition/SKILL.md` was cleared, and the net change is +71 markers. The `ROUTING.md` inventory validates against all 58 non-deprecated skill files, and all agent and skill YAML frontmatter parses. The repository is not fully ready for clean handoff: finalized skill ownership conflicts with nested skill calls in several skill files; the old `human-review-conducted-on` key conflict, stale glossary references, two broken internal links, duplicate research copies, a missing `codebase-design` skill reference, and unmarked recent `WORKFLOW.md` edits remain. No reviewed artifacts were changed.

<!-- AI-generated documentation (not reviewed by a human) -->
## Findings

<!-- AI-generated documentation (not reviewed by a human) -->
| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Medium | Verified conflict | Finalized `ROUTING.md` ownership conflicts with nested skill calls. Scribe-owned `16.02` calls Planner-only `16.01`; Scribe-owned `13.01` calls Planner-only `16.01`, `13.02`, and `13.03`; Scribe-owned `12.01` calls Planner-only grilling and Builder-only prototype; Planner-owned `23.01` calls Scribe-only `21.01`; all-agent `07.01` calls Scribe-only `03.02`; all-agent `04.03` calls Planner-only `16.01`; Manager/Reviewer `09.01` loads Scribe-only `21.01`; all-agent `73.01` points to `71.01`, `31.01`, and `72.01`, which not every allowed agent can load. | `ROUTING.md:22,26,28,30,34-42,44,46,48-49,63,65`; `skills/10-19-discovery-planning/16-decision-grilling/16.02-grill-with-docs/SKILL.md:9`; `skills/10-19-discovery-planning/13-idea-development/13.01-brainstorming/SKILL.md:16,24,26,28,30,34,64`; `skills/10-19-discovery-planning/12-wayfinding/12.01-wayfinder/SKILL.md:78-79,111,124`; `skills/20-29-design-architecture/23-codebase-architecture/23.01-improve-codebase-architecture/SKILL.md:66`; `skills/00-09-system/07-retrospectives/07.01-retro/SKILL.md:11`; `skills/00-09-system/04-session-handoff/04.03-to-chatbot/SKILL.md:18`; `skills/00-09-system/09-mental-map/09.01-check-mental-map/SKILL.md:101`; `skills/70-79-documentation/73-code-explanation/73.01-explain-code/SKILL.md:33-35` |
| Low | Verified conflict | `AGENTS.md` defines the human-review tag key as `human-review-conducted`, but `42.01-human-review/SKILL.md` still requires `human-review-conducted-on`; the 2026-12-15 packets also treat the old key as required. | `AGENTS.md:34-46`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:107-116`; `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:21,40` |
| Low | Verified conflict | `GLOSSARY.md` references absent `**Context**` and `**Context pointer**` terms; the defined terms are `Domain` and `Domain pointer`. | `GLOSSARY.md:77,90,104,349-356` |
| Low | Verified conflict | Two internal documentation links are broken: `../GLOSSARY.md` from `docs/research/` resolves outside `docs/`, and `../../../../research/opencode-agent-creation.md` resolves to an absent root `research/` file instead of `docs/research/`. | `docs/research/GLOSSARY.md:9`; `skills/00-09-system/03-agent-authoring/03.03-agent-creation/SKILL.md:77` |
| Low | Possible risk | `research/duties-to-skills-playbook.md` and `research/source-pack-and-research-protocol.md` remain byte-identical to their `docs/research/` copies, duplicating 17 markers; future edits can diverge. | `research/duties-to-skills-playbook.md:1-213`; `docs/research/duties-to-skills-playbook.md:1-213`; `research/source-pack-and-research-protocol.md:1-110`; `docs/research/source-pack-and-research-protocol.md:1-110`; `cmp -s` result |
| Low | Possible risk | Several skills call or reference a `codebase-design` skill that does not exist under `skills/` and has no `ROUTING.md` row. Other legacy names such as `grilling`, `prototype`, and `domain-modeling` are also used instead of current skill IDs. | `skills/20-29-design-architecture/23-codebase-architecture/23.01-improve-codebase-architecture/SKILL.md:13,54,64,66,71`; `skills/40-49-testing-quality/41-test-design/41.01-tdd/SKILL.md:26`; `skills/00-09-system/00-skill-routing/00.01-ask-matt/SKILL.md:66,73`; `skills/20-29-design-architecture/23-codebase-architecture/23.01-improve-codebase-architecture/HTML-REPORT.md:42,108,123` |
| Low | Possible risk | `WORKFLOW.md` has no exact markers and no human-review tag despite documentation edits in recent commits (`b4018e2`, `1da860c`); the working tree is clean, so the missing-marker check has no working-tree diff and older cleared markers are treated as human-cleared. | `WORKFLOW.md:18-24,105-110`; `git log --oneline -- WORKFLOW.md`; `git show --stat b4018e2`; exact-marker scan |
| Informational | Verified fact | `ROUTING.md` has 58 rows matching 58 non-deprecated skill files; IDs are sorted and unique; agent names and order are valid; Invocation matches YAML frontmatter. | `ROUTING.md:11-70`; validation script result |
| Informational | Verified fact | 246 exact marker comments across 51 files: 238 documentation markers (233 HTML, 5 YAML `#`) and 8 code markers (7 `#`, 1 JSONC `//`). | References below; exact-marker scans |

<!-- AI-generated documentation (not reviewed by a human) -->
## Specification review

<!-- AI-generated documentation (not reviewed by a human) -->
Not applicable. No `spec/` directory and no local specification instance files were found. Two bundled schemas exist: `skills/10-19-discovery-planning/11-spec-authoring/11.01-sdd-json-spec/spec.schema.json` and `skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/spec.schema.yaml`; both parsed and passed `jsonschema.Draft202012Validator.check_schema`. The two `check_spec_order.sh` scripts passed `bash -n` and exited 2 with usage text when called without arguments. `docs/agents/issue-tracker.md:3` states that issues and specs for this repository live as GitHub issues, so tracker-based spec review was not performed.

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checks

<!-- AI-generated documentation (not reviewed by a human) -->
| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Working-tree state | Identify branch, staged, unstaged, and untracked paths. | Clean at `HEAD` `b4018e2` on `review`, in sync with `origin/review`; only ignored local files `cli.json` and `service.json`; no stash. | passed | `git status --short --branch`; `git status --ignored --short`; `git stash list` |
| Exact marker scan | Count every exact HTML, YAML `#`, and code marker. | 246 markers in 51 files: 233 HTML documentation, 5 YAML `#` documentation, 7 `#` code, 1 JSONC `//` code. | passed | Exact-marker script; references below |
| Literal-phrase exclusion | Exclude marker text in prose, templates, and packet tables from the marker inventory. | Existing packet table rows, `AGENTS.md:28-32`, and `HUMAN-REVIEW-PACKET-TEMPLATE.md:56` are literal mentions, not markers. | passed | Exact-marker scans; reference table |
| Human-review-tag search | Find valid `human-review-conducted` frontmatter tags with the `YYYY-MM-DD HH:MM:SS` format. | One tag found: `2026-12-14 14:57:00` in the 2026-12-14 packet; file last committed at `711cd28` with no later edits; no `human-review-conducted-on` keys found. | passed | `docs/reviews/human-review-2026-12-14-repository-marker-audit.md:1-3`; `git log` for that file |
| Routing inventory validation | `ROUTING.md` rows match all non-deprecated `SKILL.md` files and frontmatter. | 58 rows and 58 skill files; no missing, extra, duplicate, unsorted, invalid-agent, invocation-mismatch, or empty-purpose entries. | passed | Validation script; `ROUTING.md:11-70` |
| YAML frontmatter parse | Agent and skill frontmatter parses. | All 10 agent profiles and all skill files parsed without error. | passed | `python3` YAML parse check |
| Internal link check | Local Markdown links resolve to existing files. | Two real broken links plus illustrative/placeholder targets in `GLOSSARY-FORMAT.md:105-107` and `12.01-wayfinder/SKILL.md:44`. | failed | Link scan; findings above |
| Duplicate research check | Compare `research/` and `docs/research/` for identical files. | Two files remain byte-identical; `docs/research/GLOSSARY.md` has no `research/` copy. | passed | `cmp -s`; directory listings |
| Specification discovery | Find local specs and schemas. | No local spec instances; two bundled schemas. | passed | `find` scan |
| Schema syntax and meta-schema validation | Both schema files parse and are valid JSON Schemas. | JSON and YAML parsed; both passed `Draft202012Validator.check_schema`. | passed | `python3` JSON/YAML load; `jsonschema` |
| Script syntax | Both `check_spec_order.sh` scripts parse without shell syntax errors. | `bash -n` passed for both. | passed | `bash -n` on both scripts |
| Script usage exit code | Both scripts print usage and exit 2 when called without arguments. | Both exited 2. | passed | `check_spec_order.sh` no-argument runs |
| Marker boundary review | Inspect each marker's complete adjacent unit. | All 246 exact markers located; 174 unchanged ranges carried forward from the previous follow-up packet; changed/new files and the prior packet re-inspected against the current snapshot. | passed | References below |
| Spec instance validation | Validate a local spec against a schema. | Not run; no local spec instance exists. | not run | Specification discovery |
| Tracker spec review | Read GitHub issues that hold specs. | Not run; no `gh` command approved or executed. | not run | `docs/agents/issue-tracker.md:3` |
| Runtime checks | Run project runtime checks if relevant. | Not run; documentation and configuration repository only; no test suite or dependency manifest found. | not run | Repository scan |

<!-- AI-generated documentation (not reviewed by a human) -->
## Review-marker audit

<!-- AI-generated documentation (not reviewed by a human) -->
The in-scope set is the whole repository at `HEAD` (`b4018e2`), excluding `.git` and the new packet output. It includes unchanged files, the duplicate files under `research/`, and the existing packets under `docs/reviews/`, including the 2026-12-16 follow-up packet. All 246 exact markers were located: 233 HTML documentation comments, 5 YAML `#` documentation comments in frontmatter, 7 `#` code comments (4 in agent YAML, 2 scripts, 1 schema), and 1 JSONC `//` code comment. Complete adjacent units were inspected internally or carried forward from the unchanged previous snapshot. Frontmatter markers are recorded as complete frontmatter blocks because their attachment is ambiguous; script markers at line 2 are recorded through the end of the script; heading markers followed by separately marked content stop at the heading. No source markers were cleared or restored by this review. The new packet is excluded from its own inventory and carries the markers required by `AGENTS.md`.

<!-- AI-generated documentation (not reviewed by a human) -->
### Marked AI-content references

<!-- AI-generated documentation (not reviewed by a human) -->
One row per exact marker. Ranges include the marker and its complete adjacent structural unit. Do not treat literal marker text in packet tables as additional markers.

<!-- AI-generated documentation (not reviewed by a human) -->
| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| `CLEAN_CODE.md:1-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `GLOSSARY.md:500-503` | AI-generated documentation (not reviewed by a human) | Documentation |
| `README.md:10-11` | AI-generated documentation (not reviewed by a human) | Documentation |
| `README.md:27-39` | AI-generated documentation (not reviewed by a human) | Documentation |
| `README.md:50-70` | AI-generated documentation (not reviewed by a human) | Documentation |
| `README.md:103-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `RESOURCES.md:24-33` | AI-generated documentation (not reviewed by a human) | Documentation |
| `ROUTING.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `ROUTING.md:4-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `ROUTING.md:10-70` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `agents/manager.md:95-101` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:103-106` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:108-111` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/manager.md:113-164` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/planner.md:80-158` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/scribe.md:1-61` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/scribe.md:63-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/scribe.md:66-71` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/scribe.md:73-106` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:1-28` | AI-generated code (unreviewed by a human) | Code |
| `agents/synthesizer.md:30-31` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:33-36` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:40-47` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:51-57` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:61-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `agents/synthesizer.md:68-71` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:4-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:10-17` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:21-49` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:53-63` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0001-model-council-agent-workflow.md:67-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:4-7` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:11-17` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:21-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:47-59` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0002-session-definition-skill.md:63-70` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0003-spec-field-order.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0003-spec-field-order.md:4-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0003-spec-field-order.md:10-13` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0003-spec-field-order.md:17-26` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0003-spec-field-order.md:30-35` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0004-skill-routing.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0004-skill-routing.md:4-10` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0004-skill-routing.md:12-20` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/adr/0004-skill-routing.md:22-31` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:1-4` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:6-7` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:11-12` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:14-17` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:39-52` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:54-79` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:81-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:112-133` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/research/GLOSSARY.md:135-144` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:4-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:7-12` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:14-15` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:17-18` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:20-21` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:23-32` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:34-35` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:37-38` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:40-41` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:43-61` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:63-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:66-67` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:69-70` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:72-73` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:75-252` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:254-255` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:257-266` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:268-269` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:271-278` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:280-281` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review-2.md:283-288` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:1-2` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:4-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:7-12` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:14-15` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:17-18` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:20-21` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:23-34` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:36-37` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:39-40` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:42-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:45-62` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:64-65` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:67-68` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:70-71` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:73-74` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:76-276` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:278-279` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:281-289` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:291-292` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:294-301` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:303-304` | AI-generated documentation (not reviewed by a human) | Documentation |
| `docs/reviews/human-review-2026-12-16-repository-review.md:306-310` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `research/source-pack-and-research-protocol.md:1-6` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:8-43` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:45-64` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:66-83` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:84-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `research/source-pack-and-research-protocol.md:100-110` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.01-ask-matt/SKILL.md:30-36` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:9-10` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:12-18` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:22-34` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:44-50` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:54-60` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:64-81` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:85-116` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:120-150` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:154-163` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/00-skill-routing/00.02-skill-router/SKILL.md:167-178` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:7-13` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:15-28` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:30-37` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:39-46` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:48-56` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:58-79` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:81-141` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:143-178` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:180-193` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.05-follow-workflow/SKILL.md:195-210` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL.md:14-44` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL.md:46-109` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/03-agent-authoring/03.01-skill-creation/SKILL.md:111-116` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/06-taxonomy/06.01-johnny-decimal/SKILL.md:20-25` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/06-taxonomy/06.01-johnny-decimal/SKILL.md:44-50` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/11-spec-authoring/11.01-sdd-json-spec/SKILL.md:13-34` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/11-spec-authoring/11.01-sdd-json-spec/SKILL.md:38-52` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/11-spec-authoring/11.01-sdd-json-spec/check_spec_order.sh:2-109` | AI-generated code (unreviewed by a human) | Code |
| `skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/SKILL.md:12-26` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/SKILL.md:30-41` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/check_spec_order.sh:2-114` | AI-generated code (unreviewed by a human) | Code |
| `skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/spec.schema.yaml:35-45` | AI-generated code (unreviewed by a human) | Code |
| `skills/10-19-discovery-planning/16-decision-grilling/16.03-devils-advocate/SKILL.md:6-30` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/20-29-design-architecture/22-algorithms/22.01-algorithm-design/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.01-create-skeleton/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/32-scaffolding/32.02-implement-skeleton/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/33-change-discipline/33.01-slow-down/SKILL.md:1-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md:7-8` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md:12-13` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/30-39-implementation/34-spec-implementation/34.01-implement/SKILL.md:19-20` | AI-generated documentation (not reviewed by a human) | Documentation |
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
- Literal mentions of marker phrases in prose, templates, and existing packet tables are not marker comments.
- Existing packets under `docs/reviews/` are existing artifacts and included; the new packet is excluded from its own inventory.
- Marker ranges use the marker plus the attached paragraph, list item or segment, table, section, or complete code block. Mid-list and frontmatter boundaries are recorded at the smallest defensible unit and flagged where ambiguous.
- Script markers at line 2 are recorded through the end of the script; heading markers followed by separately marked content stop at the heading.
- Missing-marker checks apply only to blocks changed in the current diff. The working tree is clean, so earlier cleared markers and unmarked existing files are treated as human-cleared; recent `WORKFLOW.md` edits are flagged as a possible risk rather than an automatic marker restoration.
- Ignored local files `cli.json` and `service.json` were not read.
- Unchanged files' marker ranges were carried forward from the 2026-12-16 follow-up packet; changed files and the prior packet were re-inspected against the current snapshot.
- The 2026-12-14 tag format is valid under `AGENTS.md`; the conflict with the skill's old key remains open rather than being resolved by this packet.

<!-- AI-generated documentation (not reviewed by a human) -->
## Open questions and decisions

<!-- AI-generated documentation (not reviewed by a human) -->
| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| How should the nested skill-call conflicts be resolved: change `ROUTING.md` ownership, or revise skill texts to hand off or stop when a called skill is unavailable? | Choose ownership changes or skill-text edits; preserve the approved routing design or update it explicitly. | `ROUTING.md`; affected skills listed in the Medium finding |
| Should the human-review tag key be standardized to `human-review-conducted` in the skill and old packet references, or should the key change be reverted in `AGENTS.md`? | Choose the authoritative key and update the mismatched documentation. | `AGENTS.md:34-46`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:107-116`; `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:21,40` |
| Should the remaining stale `**Context**` and `**Context pointer**` references be fixed? | Approve a documentation edit to `GLOSSARY.md`. | `GLOSSARY.md:77,90,104` |
| Should the two broken internal links be fixed? | Approve link corrections to the intended targets. | `docs/research/GLOSSARY.md:9`; `skills/00-09-system/03-agent-authoring/03.03-agent-creation/SKILL.md:77` |
| Should the remaining duplicate `research/` copies be kept, removed, or archived? | Choose the canonical copy and whether to delete the others. | `research/duties-to-skills-playbook.md`; `research/source-pack-and-research-protocol.md`; matching `docs/research/` files |
| Should the absent `codebase-design` skill be added or should references be updated to current skill IDs? | Decide whether to create a skill or replace the stale references. | Skill files and HTML report references listed in the Low finding plus `ROUTING.md` if a skill is added |
| Should recent `WORKFLOW.md` edits receive AI review markers or be confirmed human-reviewed? | Confirm whether the edits were human-authored/cleared or need markers before readiness. | `WORKFLOW.md:18-24,105-110` |
| Which marked blocks have you reviewed? | Human reports exact `path:line-range` references after review. Markers remain unchanged until then. | References above |

<!-- AI-generated documentation (not reviewed by a human) -->
## Changes

<!-- AI-generated documentation (not reviewed by a human) -->
- Created this packet at `docs/reviews/human-review-2026-12-17-step-0-readiness.md`.
- No reviewed artifacts were changed by this review.
- Checks run: read-only `git status`, `git log`, `git ls-files`, `find`, exact-marker scans, routing validation, YAML parsing, duplicate `cmp -s`, internal link scan, schema parsing, `jsonschema.Draft202012Validator.check_schema`, `bash -n`, and no-argument script runs.
- Checks not run: local spec instance validation (no instances), GitHub issue review via `gh`, and repository runtime checks (none applicable).
