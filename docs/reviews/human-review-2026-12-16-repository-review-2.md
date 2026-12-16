<!-- AI-generated documentation (not reviewed by a human) -->
# Human-review packet: whole-repository review (follow-up)

<!-- AI-generated documentation (not reviewed by a human) -->
## Review scope

<!-- AI-generated documentation (not reviewed by a human) -->
- **Packet file:** `docs/reviews/human-review-2026-12-16-repository-review-2.md`
- **Request:** Create a new human-review packet using `42.01-human-review`, then commit it; repository-wide review of the current snapshot.
- **Repository/worktree:** `/home/cody/.config/opencode`
- **Scope/diff base:** Whole repository at `HEAD` (`aaa7c5c`) on branch `review`, excluding `.git` and the new packet. `git status --porcelain=v1 --untracked-files=all` reported a clean working tree with no staged, unstaged, or untracked paths before packet creation, so there is no working-tree diff base. Existing packets under `docs/reviews/` are included as existing artifacts, including the 2026-12-16 packet, whose markers now count.
- **Applicable rules and sources:** `AGENTS.md:19-25` (session start), `AGENTS.md:26-46` (review markers and human-review tag), `AGENTS.md:48-53` (specs and code quality), `CLEAN_CODE.md:1-99`, `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:13-30,92-137`, and `skills/40-49-testing-quality/42-code-review/42.01-human-review/HUMAN-REVIEW-PACKET-TEMPLATE.md:46-70`. Only the root `AGENTS.md` was found.

<!-- AI-generated documentation (not reviewed by a human) -->
## Summary

<!-- AI-generated documentation (not reviewed by a human) -->
The snapshot contains **175 exact marker comments across 38 files**: 167 documentation markers (163 HTML comments and 4 YAML `#` comments in frontmatter) and 8 code markers (7 `#` comments and 1 JSONC `//` comment). Relative to the previous 2026-12-16 snapshot (198 markers across 45 files), 45 markers were cleared and the previous packet's 22 markers now count as existing artifacts, for a net change of -23 markers. The human-review skill still requires the old `human-review-conducted-on` key, which conflicts with `AGENTS.md`. `GLOSSARY.md` still references absent `**Context**` and `**Context pointer**` terms at three lines, though the `Felivery` heading typos and two `Domain` references were fixed. Two research files remain byte-identical duplicates under `research/` and `docs/research/`, duplicating 17 markers. No local spec instances were found; both bundled schemas parse and pass a JSON Schema meta-schema check, and both `check_spec_order.sh` scripts pass syntax and usage checks. No reviewed artifacts were changed.

<!-- AI-generated documentation (not reviewed by a human) -->
## Findings

<!-- AI-generated documentation (not reviewed by a human) -->
| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Informational | Verified fact | 175 exact marker comments across 38 files: 167 documentation markers (163 HTML, 4 YAML `#`) and 8 code markers (7 `#`, 1 JSONC `//`). | References below; exact-marker scans |
| Informational | Verified fact | Relative to the previous 2026-12-16 snapshot, 45 markers were cleared across 8 files (31 in six agent profiles and 14 in two recovery skills), and the previous packet's 22 markers now count as existing artifacts. Net change: -23 markers; 38 marker-bearing files. | `docs/reviews/human-review-2026-12-16-repository-review.md:18`; exact-marker scans |
| Low | Verified conflict | `AGENTS.md` defines the human-review tag key as `human-review-conducted`, but `42.01-human-review/SKILL.md` still requires `human-review-conducted-on`. The 2026-12-15 packets also treat the old key as required. | `AGENTS.md:34-46`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:107-116`; `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:21,40` |
| Low | Verified conflict | `GLOSSARY.md` still references absent `**Context**` and `**Context pointer**` terms; the defined terms are `Domain` and `Domain pointer`. | `GLOSSARY.md:73,86,100,349-356` |
| Low | Possible risk | `research/duties-to-skills-playbook.md` and `research/source-pack-and-research-protocol.md` are byte-identical to their `docs/research/` copies, duplicating 17 markers. Future edits can diverge. | `research/duties-to-skills-playbook.md:1-213`; `docs/research/duties-to-skills-playbook.md:1-213`; `research/source-pack-and-research-protocol.md:1-110`; `docs/research/source-pack-and-research-protocol.md:1-110`; `cmp -s` result |
| Low | Possible risk | Four agent profiles have a `# AI-generated code` comment inside YAML frontmatter at line 2, and four skills have a `# AI-generated documentation` comment inside frontmatter at line 2; whether each marks the frontmatter block or the following key/body is unclear. Ranges record the full frontmatter block. | `agents/council-one.md:1-29`; `agents/council-two.md:1-29`; `agents/council-three.md:1-29`; `agents/synthesizer.md:1-28`; `skills/20-29-design-architecture/22-algorithms/22.01-algorithm-design/SKILL.md:1-5`; `skills/30-39-implementation/32-scaffolding/32.01-create-skeleton/SKILL.md:1-5`; `skills/30-39-implementation/32-scaffolding/32.02-implement-skeleton/SKILL.md:1-5`; `skills/30-39-implementation/33-change-discipline/33.01-slow-down/SKILL.md:1-5` |
| Low | Possible risk | The working tree is clean, so missing-marker checks have no diff to inspect; the 45 markers cleared in files changed since the previous snapshot are treated as prior or human-cleared. | `git status --porcelain=v1 --untracked-files=all`; `docs/reviews/human-review-2026-12-16-repository-review.md:13` |

<!-- AI-generated documentation (not reviewed by a human) -->
## Specification review

<!-- AI-generated documentation (not reviewed by a human) -->
Not applicable. No `spec/` directory and no local specification instance files were found. Two bundled schemas exist: `skills/10-19-discovery-planning/11-spec-authoring/11.01-sdd-json-spec/spec.schema.json` and `skills/10-19-discovery-planning/11-spec-authoring/11.02-sdd-yaml-spec/spec.schema.yaml`. Both parsed and passed `jsonschema.Draft202012Validator.check_schema`; no instance was available to validate against either. The two `check_spec_order.sh` scripts passed `bash -n` and returned exit code 2 with usage text when called with no arguments. `docs/agents/issue-tracker.md:3` states that issues and specs for this repo live as GitHub issues, so tracker-based spec review was not performed.

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checks

<!-- AI-generated documentation (not reviewed by a human) -->
| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Working-tree state | Identify staged, unstaged, and untracked paths. | Clean before packet creation; `HEAD` `aaa7c5c` on `review`, ahead of `origin/review` by 3 commits; no paths reported. | passed | `git status --short --branch`; `git status --porcelain=v1 --untracked-files=all` |
| Exact HTML documentation-marker scan | Find every indented or column-1 exact HTML-comment documentation marker. | 163 markers across marker-bearing files, including one indented marker at `42.01-human-review/SKILL.md:107`. | passed | Exact comment search; references below |
| Exact YAML documentation-marker scan | Find every exact `#` documentation marker. | 4 markers across 4 files. | passed | Exact `#` comment search; references below |
| Exact code-marker scan | Find every exact `#` or `//` code marker comment. | 7 `#` markers (4 in agent frontmatter, 2 in scripts, 1 in `spec.schema.yaml`) and 1 JSONC `//` marker; 0 HTML code markers. | passed | Exact comment searches; references below |
| Literal-phrase exclusion | Exclude marker text in prose, templates, and packet tables from the marker inventory. | Existing packet table rows, `AGENTS.md:28-32`, and `HUMAN-REVIEW-PACKET-TEMPLATE.md:56` are literal mentions, not markers. | passed | Exact comment searches; `AGENTS.md:28-32`; `HUMAN-REVIEW-PACKET-TEMPLATE.md:56`; existing packets under `docs/reviews/` |
| Human-review-tag search | Find valid `human-review-conducted` frontmatter tags with the `YYYY-MM-DD HH:MM:SS` format. | One tag found: `2026-12-14 14:57:00` in the 2026-12-14 packet; no `human-review-conducted-on` keys found; the tagged file was last committed at `711cd28` with no later edits. | passed | `docs/reviews/human-review-2026-12-14-repository-marker-audit.md:1-3`; `AGENTS.md:34-46`; `git log` for that file |
| Duplicate research check | Compare `research/` and `docs/research/` for identical files. | Two files byte-identical; `docs/research/GLOSSARY.md` has no `research/` copy. | passed | `cmp -s`; directory listings |
| Specification discovery | Find local specs and schemas. | No local spec instances; two bundled schemas. | passed | `find` scan; `11.01-sdd-json-spec/spec.schema.json`; `11.02-sdd-yaml-spec/spec.schema.yaml` |
| Schema syntax and meta-schema validation | Both schema files parse and are valid JSON Schemas. | JSON and YAML parsed; both passed `Draft202012Validator.check_schema`. | passed | `python3` JSON/YAML load; `jsonschema` 4.26.0 |
| Script syntax | Both `check_spec_order.sh` scripts parse without shell syntax errors. | `bash -n` passed for both. | passed | `bash -n` on both scripts |
| Script usage exit code | Both scripts print usage and exit 2 when called without arguments. | Both exited 2. | passed | `check_spec_order.sh` no-argument runs |
| Changed-marker delta check | Compare exact markers with the previous 2026-12-16 snapshot. | 45 markers cleared across 8 files; the previous packet now contributes 22 markers; net -23. | passed | Exact-marker scan; per-file comparison with `docs/reviews/human-review-2026-12-16-repository-review.md` |
| Spec instance validation | Validate a local spec against a schema. | Not run; no local spec instance exists. | not run | Specification discovery |
| Tracker spec review | Read GitHub issues that hold specs. | Not run; no `gh` command approved or executed. | not run | `docs/agents/issue-tracker.md:3` |
| Runtime checks | Run project runtime checks if relevant. | Not run; documentation and configuration repository only. | not run | No applicable suite found |
| Marker boundary review | Inspect each marker's complete adjacent unit. | All 175 exact markers located; 141 unchanged ranges carried forward from the previous 2026-12-16 packet; the 12 ADR marker blocks and 22 previous-packet blocks were re-inspected against current files. | passed | References below |

<!-- AI-generated documentation (not reviewed by a human) -->
## Review-marker audit

<!-- AI-generated documentation (not reviewed by a human) -->
The in-scope set is the whole repository at `HEAD` (`aaa7c5c`), excluding `.git` and the new packet output. It includes unchanged files, the remaining duplicate files under `research/`, and the existing packets under `docs/reviews/`, including the 2026-12-16 packet. All 175 exact markers were located: 163 HTML documentation comments (including one indented comment at `42.01-human-review/SKILL.md:107`), 4 YAML `#` documentation comments in frontmatter, 7 `#` code comments (4 in agent YAML, 2 scripts, 1 schema), and 1 JSONC `//` code comment. Complete adjacent units were inspected internally or carried forward from the unchanged previous snapshot. Frontmatter markers are recorded as complete frontmatter blocks because their attachment is ambiguous; script markers at line 2 are recorded through the end of the script; heading markers followed by separately marked content stop at the heading. No source markers were cleared or restored by this review. The new packet is excluded from its own inventory and carries the markers required by `AGENTS.md`.

<!-- AI-generated documentation (not reviewed by a human) -->
### Marked AI-content references

<!-- AI-generated documentation (not reviewed by a human) -->
One row per exact marker. Ranges include the marker and its complete adjacent structural unit. Do not treat literal marker text in the existing packet tables as additional markers.

<!-- AI-generated documentation (not reviewed by a human) -->
| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| `CLEAN_CODE.md:1-99` | AI-generated documentation (not reviewed by a human) | Documentation |
| `RESOURCES.md:24-33` | AI-generated documentation (not reviewed by a human) | Documentation |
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
| `skills/00-09-system/02-agent-instructions/02.01-session-definition/SKILL.md:6-181` | AI-generated documentation (not reviewed by a human) | Documentation |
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
- Existing packets under `docs/reviews/` are existing artifacts and included, including the 2026-12-16 packet; the new packet is excluded from its own inventory.
- Marker ranges use the marker plus the attached paragraph, list item or segment, table, section, or complete code block. Mid-list and frontmatter boundaries are recorded at the smallest defensible unit and flagged above.
- The indented marker at `42.01-human-review/SKILL.md:107` is an actual HTML comment marker attached to the paragraph at lines 108-116.
- Script markers at line 2 are recorded through the end of the script; heading markers followed by separately marked content stop at the heading.
- Missing-marker checks apply only to blocks changed in the current diff. The working tree is clean, so the 45 markers cleared in commits since the previous packet are treated as human-cleared and are not reported or restored.
- Unchanged files' marker ranges were carried forward from the previous 2026-12-16 packet; changed ADR blocks and the previous packet's blocks were re-inspected against the current snapshot.
- The 2026-12-14 tag format is valid under `AGENTS.md`; the conflict with the skill's old key remains open rather than being resolved by this packet.

<!-- AI-generated documentation (not reviewed by a human) -->
## Open questions and decisions

<!-- AI-generated documentation (not reviewed by a human) -->
| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| Should the human-review tag key be standardized to `human-review-conducted` in the skill and old packet references, or should the key change be reverted in `AGENTS.md`? | Choose the authoritative key and update the mismatched documentation. | `AGENTS.md:34-46`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md:107-116`; `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:21,40` |
| Should the remaining stale `**Context**` and `**Context pointer**` references be fixed? The `Felivery` heading typos and two `Domain` references were fixed in `ff51f75`. | Approve a documentation edit to `GLOSSARY.md`. | `GLOSSARY.md:73,86,100` |
| Do the line-2 frontmatter markers cover the whole frontmatter or the following key/body? | Confirm intended coverage; adjust markers only if needed. | `agents/council-one.md`; `agents/council-two.md`; `agents/council-three.md`; `agents/synthesizer.md`; `22.01-algorithm-design/SKILL.md`; `32.01-create-skeleton/SKILL.md`; `32.02-implement-skeleton/SKILL.md`; `33.01-slow-down/SKILL.md` |
| Should the remaining duplicate `research/` copies be kept, removed, or archived? | Choose the canonical copy and whether to delete the others. | `research/duties-to-skills-playbook.md`; `research/source-pack-and-research-protocol.md`; matching `docs/research/` files |
| Which marked blocks have you reviewed? | Human reports exact `path:line-range` references after review. Markers remain unchanged until then. | References above |

<!-- AI-generated documentation (not reviewed by a human) -->
## Changes

<!-- AI-generated documentation (not reviewed by a human) -->
- Created this packet at `docs/reviews/human-review-2026-12-16-repository-review-2.md`.
- No reviewed artifacts were changed by this review.
- Existing packets under `docs/reviews/` remain in place.
- Checks run: read-only `git status`, `git log`, `git ls-files`, `find`, exact-marker scans, duplicate `cmp -s`, schema parsing, `jsonschema.Draft202012Validator.check_schema`, `bash -n`, no-argument script runs, and marker-unit inspection.
- Checks not run: local spec instance validation (no instances), GitHub issue review via `gh`, and repository runtime checks (none applicable).
