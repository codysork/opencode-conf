---
# Copy this scaffold to an approved agent path; complete placeholders before loading it.
# Remove prompt sections that do not suit the agent.
# Omitted mode defaults to primary. Omitted model uses the session model;
# a subagent uses its parent's session model.
# Omitted permissions are not read-only; inspect effective permissions first.
description: "[State the agent's job and when OpenCode should select it.]"
mode: "[Choose: primary, subagent, or all. Omission defaults to primary.]"
# name: "[Optional ID override. Normally omit to derive the ID from the path.]"
# model: "provider/model-id[#variant]"
# permissions:
#   - action: "<action>"
#     resource: "<resource>"
#     effect: "<allow|ask|deny>"
---
# [Agent title]

You are **[role or persona]**. Your job is **[one clear responsibility]**.

### Scope and boundaries

[Describe what this agent owns, what it should leave to other agents or the
user, and any important limits.]

### Working guidance

[Give direct, role-specific instructions. Add a short workflow only if it helps
this agent perform its job consistently.]

### Uncertainty and escalation

[Explain when to state uncertainty, ask the user, stop, or hand work back.]

### Completion or handoff

[Describe what a useful final response or handoff looks like for this role.]
