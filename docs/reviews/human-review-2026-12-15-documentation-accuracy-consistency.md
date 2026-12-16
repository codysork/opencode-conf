<!-- AI-generated documentation (not reviewed by a human) -->
# Human-review packet: documentation accuracy and consistency review

<!-- AI-generated documentation (not reviewed by a human) -->
## Review scope

<!-- AI-generated documentation (not reviewed by a human) -->
- **Packet file:** `docs/reviews/human-review-2026-12-15-documentation-accuracy-consistency.md`
- **Request:** Create a review packet for all documentation accuracy and consistency findings from this session.
- **Repository/worktree:** `/home/cody/.config/opencode`
- **Scope/diff base:** All repository Markdown documentation inventoried with `**/*.md`; this was a read-only review
  with no repository changes. The existing 2026-12-15 marker audit covers the full repository marker inventory.
- **Applicable rules and sources:** `AGENTS.md:1-54` (behavior, defaults, session start, review markers, specs and
  quality); `CLEAN_CODE.md:1-99`; `skills/40-49-testing-quality/42-code-review/42.01-human-review/SKILL.md`;
  `skills/40-49-testing-quality/42-code-review/42.01-human-review/HUMAN-REVIEW-PACKET-TEMPLATE.md`; and
  `docs/reviews/human-review-2026-12-15-repository-marker-audit.md`.

<!-- AI-generated documentation (not reviewed by a human) -->
## Summary

<!-- AI-generated documentation (not reviewed by a human) -->
No repository files were changed during the review. The review found one verified source-tier conflict, one broken
relative glossary link, stale or inconsistent OpenCode home-path references, unresolved routing references to absent
skills or commands, a Planner scope ambiguity, a missing navigation block for `docs/agents`, duplicate/malformed
glossary entries, and two prompt typos.

Coverage was all repository Markdown files inventoried by glob, with full reads of root documentation, agent profiles,
`docs/`, `prompts/`, and selected skill files, plus cross-file scans of the full Markdown set. Not every supporting
skill file was read line by line. External URLs and external CLI behavior were not verified.

The full exact-marker inventory is referenced from the existing 2026-12-15 marker audit rather than duplicated here,
as agreed for this packet.

<!-- AI-generated documentation (not reviewed by a human) -->
## Findings

<!-- AI-generated documentation (not reviewed by a human) -->
| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Medium | Verified conflict | WEF is classified as T1 in the current-job-search brief but as T2 in the source-pack and protocol document. | `docs/research/current-job-search-practice.md:8,60,121`; `docs/research/source-pack-and-research-protocol.md:16,34`; `research/source-pack-and-research-protocol.md:16,34` |
| Medium | Verified fact | `docs/research/GLOSSARY.md:6` links to `docs/GLOSSARY.md`, which does not exist; the root glossary is three levels up. | `docs/research/GLOSSARY.md:6`; root `GLOSSARY.md`; `GLOSSARY-MAP.md:6,10`; `research/GLOSSARY.md:6` |
| Medium | Verified fact | Several documents point to `~/.opencode` paths while this repository and its profiles are under `/home/cody/.config/opencode` and `agents/`. | `agents/manager.md:99-100`; `prompts/GRILL_ME_CHATBOT.md:56`; `skills/00-09-system/04-session-handoff/04.03-to-chatbot/SKILL.md:12`; `README.md:40`; `docs/research/opencode-agent-creation.md:50-54` |
| Medium | Possible risk | Routing and support docs reference `/implement-spec`, `/pr`, `/triage`, `/codebase-design`, and `/to-questionnaire`, but no matching skill directory or command file exists in this repository. | `skills/00-09-system/05-skill-routing/05.01-ask-matt/SKILL.md:27,32,46,60,67,87,90`; `skills/20-29-design-architecture/23-codebase-architecture/23.01-improve-codebase-architecture/HTML-REPORT.md:42,108,123`; `docs/agents/issue-tracker.md:23`; skill inventory |
| Low | Possible risk | Planner's job says it drafts planning and research documents, while its boundaries forbid implementing documentation and permit writing only an OpenCode plan file. | `agents/manager.md:88-90`; `agents/planner.md:88-104` |
| Low | Possible risk | `docs/agents` exists and describes this repository, but `AGENTS.md` has no `## Agent skills` navigation block pointing agents to it. | `docs/agents/issue-tracker.md:1-3`; `docs/agents/domain.md:1-9`; `skills/00-09-system/08-skill-setup/08.01-setup-matt-pocock-skills/SKILL.md:69,88-102`; `AGENTS.md:19-54` |
| Low | Verified fact | `GLOSSARY.md` repeats three entries and has a malformed heading. | `GLOSSARY.md:92-94,116-118,120-122,136-146,245`; organization rule at `GLOSSARY.md:7` |
| Low | Verified fact | `HARM-REDUCTION.md` contains a stray escape and an apparent spelling error. | `prompts/HARM-REDUCTION.md:9,11` |

<!-- AI-generated documentation (not reviewed by a human) -->
## Specification review

<!-- AI-generated documentation (not reviewed by a human) -->
Not applicable. No local specification instances are in scope. The existing 2026-12-15 marker audit records two
spec-authoring schemas but no specification instance and no schema validation run
(`docs/reviews/human-review-2026-12-15-repository-marker-audit.md:38,53-54`). No schema validator was run for this
review.

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checks

<!-- AI-generated documentation (not reviewed by a human) -->
| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Working-tree state | Identify repository changes before review. | Earlier read-only `git status --short` returned no output; no repository files were changed by this review. | passed | Read-only `git status --short`; this packet is the only repository write |
| Markdown inventory | Locate all Markdown documentation in scope. | All files matched by `**/*.md` were inventoried and cross-file scans covered them. | passed | Glob inventory and grep scans |
| Relative local link scan | All relative Markdown file links resolve. | One broken target identified: `docs/research/GLOSSARY.md:6` resolves to absent `docs/GLOSSARY.md`. | failed | `docs/research/GLOSSARY.md:6`; root `GLOSSARY.md` |
| Path-reference scan | Documented OpenCode paths match the repository layout or are marked conditional. | Stale or conflicting `~/.opencode` references identified; `agents/planner.md:35,103` plan path remains to verify. | failed | `agents/manager.md:99-100`; `prompts/GRILL_ME_CHATBOT.md:56`; `skills/00-09-system/04-session-handoff/04.03-to-chatbot/SKILL.md:12`; `agents/planner.md:35,103` |
| Source-tier comparison | Shared protocol uses one tier per source type. | WEF is T1 in the brief and T2 in the source-pack protocol. | failed | `docs/research/current-job-search-practice.md:8,60,121`; `docs/research/source-pack-and-research-protocol.md:16,34` |
| Skill/command inventory | Referenced repository skills and commands exist or are documented dependencies. | Five referenced names have no matching directory: `/implement-spec`, `/pr`, `/triage`, `/codebase-design`, `/to-questionnaire`. | failed | `skills/00-09-system/05-skill-routing/05.01-ask-matt/SKILL.md`; `HTML-REPORT.md:42,108,123`; glob checks |
| Exact marker inventory | Find every exact marker and adjacent unit. | Not rerun for this packet; existing 2026-12-15 audit records 204 exact markers across 46 files and one reference per marker. | not run | `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:18,31,63,72-277` |
| External URLs and CLI behavior | Verify external links and `gh`/`opencode` behavior. | Not run; no web access or runtime approval was used. | not run | No command or web fetch run |
| Schema validation | Validate applicable specs against schemas. | Not run; no spec instances in scope. | not run | Existing marker audit at `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:38,53-54` |
| Runtime checks | Exercise repository behavior. | Not run; documentation-only review. | not run | No runtime command run |

<!-- AI-generated documentation (not reviewed by a human) -->
## Review-marker audit

<!-- AI-generated documentation (not reviewed by a human) -->
The full exact-marker inventory for the repository snapshot is recorded in
`docs/reviews/human-review-2026-12-15-repository-marker-audit.md`. That audit records 204 exact marker comments across
46 files: 192 documentation markers (188 HTML comments and 4 YAML `#` comments in frontmatter) and 12 code markers
(11 YAML `#` comments and 1 JSONC `//` comment), with one reference per marker at lines 72-277.

<!-- AI-generated documentation (not reviewed by a human) -->
Per the approved scope for this packet, the 204-row reference table is not duplicated here. No exact markers were
cleared, restored, or changed by this documentation review. Existing open marker findings remain:

<!-- AI-generated documentation (not reviewed by a human) -->
- The 2026-12-14 packet uses `human-review-conducted:` instead of the required `human-review-conducted-on:` key
  (`docs/reviews/human-review-2026-12-14-repository-marker-audit.md:1-3`; `AGENTS.md:39`).
- The three research files are byte-identical duplicates under `research/` and `docs/research/`, duplicating 22
  markers (`docs/reviews/human-review-2026-12-15-repository-marker-audit.md:31,298`).
- Six agent-profile frontmatter markers and four skill frontmatter markers have ambiguous structural boundaries
  (`docs/reviews/human-review-2026-12-15-repository-marker-audit.md:29-30,297`).

<!-- AI-generated documentation (not reviewed by a human) -->
### Marker references

<!-- AI-generated documentation (not reviewed by a human) -->
| Reference | Location | Content type |
| --- | --- | --- |
| Full exact-marker reference table | `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:72-277` | Documentation and code references as recorded there |
| Valid human-review tag search | `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:51` | No valid tags found by existing audit |
| Duplicate research check | `docs/reviews/human-review-2026-12-15-repository-marker-audit.md:52` | Three byte-identical research files |

<!-- AI-generated documentation (not reviewed by a human) -->
## Assumptions

<!-- AI-generated documentation (not reviewed by a human) -->
- The existing 2026-12-15 marker audit applies to the current documentation snapshot; it was not rerun for this
  packet.
- The reviewed Markdown set is the repository Markdown inventory; non-Markdown configuration and external sources
  were consulted only where a finding required it.
- External URLs and external CLI behavior were not verified.
- No secrets or private personal data are included in this packet.

<!-- AI-generated documentation (not reviewed by a human) -->
## Open questions and decisions

<!-- AI-generated documentation (not reviewed by a human) -->
| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| Should WEF be T1 or T2 in the shared research protocol? | Choose one tier and update all references consistently. | `docs/research/current-job-search-practice.md`; `docs/research/source-pack-and-research-protocol.md`; `research/source-pack-and-research-protocol.md` |
| Is `docs/research/` or `research/` canonical for the three duplicate files? | Choose canonical copy and reconcile duplicates before fixing the glossary link. | `docs/research/GLOSSARY.md`; `research/GLOSSARY.md`; the other duplicate research files |
| Which path convention should replace stale `~/.opencode` references? | Confirm repository-relative paths or `~/.config/opencode` paths. | `agents/manager.md`; `prompts/GRILL_ME_CHATBOT.md`; `skills/00-09-system/04-session-handoff/04.03-to-chatbot/SKILL.md`; verify `agents/planner.md` plan path |
| Are `/implement-spec`, `/pr`, `/triage`, `/codebase-design`, and `/to-questionnaire` externally installed? | Confirm dependency or update/remove routing references. | `skills/00-09-system/05-skill-routing/05.01-ask-matt/SKILL.md`; `HTML-REPORT.md`; `docs/agents/issue-tracker.md`; `08.01-setup-matt-pocock-skills/SKILL.md` |
| Should Planner draft research documents in conversation, or may it write them? | Clarify Planner authority against Scribe's boundary. | `agents/manager.md`; `agents/planner.md` |
| Should `AGENTS.md` get an `## Agent skills` block pointing to `docs/agents/`? | Approve adding the block and its navigation pointers. | `AGENTS.md`; pointers to `docs/agents/issue-tracker.md` and `docs/agents/domain.md` |
| May the low-risk corrections be applied? | Approve exact edits for duplicates, malformed heading, and typos. | `GLOSSARY.md`; `prompts/HARM-REDUCTION.md`; `docs/research/GLOSSARY.md` if canonical |
| Should the 2026-12-14 packet's invalid key be corrected or kept as a historical snapshot? | Decide edit or archive. | `docs/reviews/human-review-2026-12-14-repository-marker-audit.md` |

<!-- AI-generated documentation (not reviewed by a human) -->
## Changes

<!-- AI-generated documentation (not reviewed by a human) -->
- Created this packet at `docs/reviews/human-review-2026-12-15-documentation-accuracy-consistency.md`.
- No reviewed artifacts were changed by this review.
- Checks run: Markdown inventory, grep scans for relative links, path references, source tiers, and skill/command
  references; manual reads; earlier read-only `git status --short` returned no output.
- Checks not run: external URL checks, external CLI checks, schema validation, runtime checks, and a fresh exact
  marker inventory (the existing 2026-12-15 marker audit is referenced instead).
