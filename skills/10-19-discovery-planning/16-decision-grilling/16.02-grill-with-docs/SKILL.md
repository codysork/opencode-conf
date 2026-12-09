---
name: grill-with-docs
description: Runs a relentless interview to sharpen a plan or design while creating ADRs and a glossary as you go. Use when working in a repo and you want the interview to leave a documented trail of terms and decisions.
human-reviewed: 2026-12-09 13:52:00
---

When called by another skill, follow its tool and file scope. Require explicit user approval for each exact project-document path before creating or editing it; a prior approval counts only for paths it named. The skill call itself does not grant file-write permission.

Call the Skill tool twice, for `16.01-grilling` and `21.01-domain-modeling`.
