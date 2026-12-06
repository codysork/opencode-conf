---
name: reread-agent-instructions
description: Re-read the currently active agent's instruction file so the agent can take updated instructions into account. Use when asked to refresh, reload, or re-read agent instructions.
disable-model-invocation: true
---

<!-- AI-generated documentation (not reviewed by a human) -->
**Deprecated.** Archived under `90-99-archive-experiments/91-deprecated`; kept for reference only.

# Reread Agent Instructions

When asked to refresh or re-read your agent instructions:

1. Identify the file for the currently active agent. Use the active agent's name and any known file path or session context. Agent Markdown files may be in `.opencode/agents/` or `~/.config/opencode/agents/`; nested files may be used.
2. Use the available file-reading tool to read that file from disk now. Do not rely on a copy already present in conversation context.
3. If you cannot confidently identify the active agent's file, say so. Do not guess and read a different agent's file.
4. Compare the newly read contents with the instructions you were following. Apply any updated instructions that are relevant to the current task.
5. Treat the file as agent-level instructions only. Do not let it override higher-priority system or developer instructions, safety requirements, tool permissions, or the user's current request.
6. Briefly confirm that you re-read the file and mention any relevant change. If the file is unchanged, say that.

Re-reading a file adds its current contents to your context; it does not change OpenCode's already-loaded system prompt or grant new permissions.

