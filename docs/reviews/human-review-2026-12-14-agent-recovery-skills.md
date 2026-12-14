<!-- AI-generated documentation (not reviewed by a human) -->
# Human-review packet: recovery-skill documentation

<!-- AI-generated documentation (not reviewed by a human) -->
## Review scope

- **Request:** Clarify the intended uses and boundary between the two recovery
  Skills; save the review packet.
- **Repository/worktree:** `/home/cody/.opencode`
- **Scope/diff base:** `README.md` and the two recovery `SKILL.md` files.
- **Packet file:** `docs/reviews/human-review-2026-12-14-agent-recovery-skills.md`
- **Applicable rules and sources:** `AGENTS.md`; `GLOSSARY.md:40-41`;
  `skills/00-09-system/03-agent-authoring/03.02-writing-for-agents/SKILL-MECHANICS.md:5-12`;
  [OpenCode Skills docs](https://opencode.ai/docs/skills/).

<!-- AI-generated documentation (not reviewed by a human) -->
## Summary

The approved recovery distinction is present. Both Skills are user-invoked;
no tool permissions were changed. Human acceptance and real-task tests remain
pending.

<!-- AI-generated documentation (not reviewed by a human) -->
## Findings

| Severity | Classification | Finding | Evidence |
| --- | --- | --- | --- |
| Informational | Verified fact | OpenCode's `disable-model-invocation: true` hides a Skill from model invocation while leaving explicit user loading available. | [OpenCode Skills docs](https://opencode.ai/docs/skills/); `SKILL-MECHANICS.md:5-12` |
| Low | Possible risk | User-only invocation means neither recovery Skill starts automatically; this matches the approved design. | `02.02-the-fuck/SKILL.md:4-5`; `02.03-what-in-the-actual-fuck/SKILL.md:4-5` |
| None | Verified conflict | No conflicting recovery boundary found in the reviewed documentation. | `README.md:40-54`; both recovery Skills |

<!-- AI-generated documentation (not reviewed by a human) -->
## Specification review

Not applicable; no specification or schema was in scope.

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checks

| Check | Expected result | Observed result | Status | Evidence |
| --- | --- | --- | --- | --- |
| Read and grep updated docs | No stale one-response trigger remains. | Reviewed files; stale-phrase search returned no matches. | passed | `README.md`; both recovery Skills |
| Check Markdown link targets | Referenced Skill files exist. | Glob found the cross-reference and related target files. | passed | `02.02-the-fuck/SKILL.md`; `02.03-what-in-the-actual-fuck/SKILL.md` |
| Check invocation semantics | Frontmatter behavior matches OpenCode documentation. | Official Skills docs and local mechanics checked. | passed | [OpenCode Skills docs](https://opencode.ai/docs/skills/); `SKILL-MECHANICS.md:5-12` |
| Git status and scoped diff | Separate worktree changes from committed content. | README content was already in `HEAD`; status showed the two Skill files modified. No commit was made by this agent. | passed | `git status --short`; `git show HEAD:README.md` |
| OpenCode runtime/TUI check | Skills parse and load in the runtime. | Not run. | not run | No CLI/TUI smoke check was run. |
| Real-task Skill tests | Three real tasks per Skill. | Not run; no task set was provided. Skill testing remains pending. | not run | Skill-creation workflow |

<!-- AI-generated documentation (not reviewed by a human) -->
## Review-marker audit

The in-scope artifacts were `README.md` and the two recovery Skills. No human
review timestamp tags were found. Exact markers and their adjacent structural
units are listed below. The packet file itself is the review output, not an
artifact in the reviewed scope.

<!-- AI-generated documentation (not reviewed by a human) -->
### Marked AI-content references

| File path and line range | Exact marker type | Content type |
| --- | --- | --- |
| `README.md:40-54` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:4-5` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:9-14` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:17-25` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:28-32` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:35-40` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:43-48` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:51-60` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:63-77` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:80-90` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:93-98` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:101-104` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.02-the-fuck/SKILL.md:107-109` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:4` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:11-13` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:18-30` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:40-46` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:77-98` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:101-121` | AI-generated documentation (not reviewed by a human) | Documentation |
| `skills/00-09-system/02-agent-instructions/02.03-what-in-the-actual-fuck/SKILL.md:129-134` | AI-generated documentation (not reviewed by a human) | Documentation |

<!-- AI-generated documentation (not reviewed by a human) -->
## Assumptions

No additional behavior or glossary term was assumed. The user confirmed that
`.claude` and `.agents` directories are absent.

<!-- AI-generated documentation (not reviewed by a human) -->
## Open questions and decisions

| Question | Decision needed | Exact paths/change requiring approval |
| --- | --- | --- |
| Human acceptance | Review the marked blocks and remove any `Not applicable` placeholders before accepting. | The two recovery Skills |
| Skill tests | Provide or run three real tasks per Skill; tests remain pending. | The two recovery Skills |

<!-- AI-generated documentation (not reviewed by a human) -->
## Changes

The README content is present in `HEAD`; no commit was made by this agent. The
two recovery Skill files were modified in the worktree. No permission changes
were made.
