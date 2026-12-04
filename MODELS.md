# OpenCode Models

Snapshot: **2026-12-04**. This is a static snapshot of the live model catalog exposed by this OpenCode workspace. The catalog changed while this file was prepared; re-read it before relying on exact availability.

## Scope and definitions

- **Scope:** 51 current chat models across four providers. The catalog reports 133 chat models including older versions; this file covers the current 51.
- **Reasoning (effort):** whether the model supports reasoning or thinking; effort levels are the OpenCode variants. `—` means no models.dev entry, not necessarily "no reasoning".
- **Tools:** tool calling. `+ structured` means structured outputs are supported.
- **Inputs:** accepted input modalities.
- **Context:** maximum context window.
- **AA IQ:** Artificial Analysis Intelligence Index v5.0.2 at the highest available effort setting. Independent benchmark, not a guarantee. `—` means no matching score. Base-model scores are not substituted for special harnesses. Scores are rounded to one decimal from AA's underlying data; AA's leaderboard may display whole numbers.
- **Cost $/M (in/out/cache):** USD per 1M tokens at the base tier: input / output / cache read. `Free` means $0. `†` marks tiered pricing; higher prices apply above the threshold listed below. Cache-write prices are omitted.
- **Status / Released:** from the OpenCode catalog.

<!-- AI-generated documentation (not reviewed by a human) -->
## Models

Sorted by AA IQ, highest first. Unscored models follow alphabetically; a missing score is not evidence of weak intelligence.

| Model | Provider | Status | Released | Reasoning (effort) | Tools | Inputs | Context | AA IQ | Cost $/M (in/out/cache) |
|---|---|---|---|---|---|---|---|---|---|
| **Gemini 4 Neon**<br>`google/gemini-4-neon` | Google | active | 2026-11-18 | Yes (low/medium/high/xhigh) | Yes + structured | text, image, video, audio, PDF | 1.05M | 61.5 | 3 / 15 / 0.15 |
| **GPT-6.1 Terra**<br>`openai/gpt-6.1-terra` | OpenAI | active | 2026-10-26 | Yes (none/low/medium/high/xhigh/max) | Yes + structured | text, image, PDF | 1.05M | 51.4 | 1 / 5 / 0.05 † |
| **Gemini 4 Argon**<br>`opencode-go/gemini-4-argon` | OpenCode Go | active | 2026-10-13 | Yes (low/medium/high) | Yes + structured | text, image, video, audio, PDF | 1.05M | 50.5 | 4 / 20 / 0.2 |
| **MiniMax M4**<br>`opencode-go/minimax-m4` | OpenCode Go | active | 2026-12-03 | Yes (low/medium/high/xhigh/max) | Yes | text, image | 1M | 46.7 | 0.8 / 3.1 / 0.05 |
| **Kimi K3.1 Pro**<br>`opencode-go/kimi-k3.1-pro` | OpenCode Go | active | 2026-10-23 | Yes (low/high/max) | Yes + structured | text, image, video | 1.05M | 46.6 | 2 / 10 / 0.2 |
| **Qwen4 Max**<br>`opencode-go/qwen4-max` | OpenCode Go | active | 2026-11-16 | Yes (none/low/high/xhigh) | Yes + structured | text, image, video | 1M | 42.8 | 1.5 / 4.5 / 0.075 |
| **GLM-5.4**<br>`opencode-go/glm-5.4` | OpenCode Go | active | 2026-12-03 | Yes (low/high/max) | Yes + structured | text, image, PDF | 1M | 41.7 | 1.4 / 4.4 / 0.26 |
| **Step 5**<br>`opencode-go/step-5` | OpenCode Go | active | 2026-11-30 | Yes | Yes | text, image, video | 1M | 40.4 | 1 / 2.7 / 0.1 |
| **Claude Haiku 5.5**<br>`opencode-go/claude-haiku-5-5` | OpenCode Go | active | 2026-10-07 | Yes (none/low/medium/high/xhigh/max) | Yes + structured | text, image, PDF | 1M | 36.5 | 0.1 / 0.5 / 0.01 † |
| **Grok 4.7**<br>`opencode-go/grok-4.7` | OpenCode Go | active | 2026-09-21 | Yes (low/medium/high/xhigh) | Yes + structured | text, image | 500K | 35.4 | 2 / 6 / 0.5 † |
| **Hy4**<br>`opencode-go/hy4` | OpenCode Go | active | 2026-11-04 | Yes (none/high) | Yes | text, image | 1.05M | 34.6 | 0.834 / 2.501 / 0.042 |
| **DeepSeek V4.1 Flash 1017**<br>`opencode-go/deepseek-v4.1-flash` | OpenCode Go | active | 2026-10-17 | Yes (low/high/max) | Yes + structured | text, image | 1M | 32.4 | 0.15 / 0.6 / 0.003 |
| **DeepSeek V4.1 Flash Free**<br>`opencode/deepseek-v4.1-flash-free` | Personal / OpenCode | active | 2026-10-17 | Yes (low/high/max) | Yes + structured | text, image | 200K | 32.4 | Free |
| **MiMo-V2.6-Pro**<br>`opencode-go/mimo-v2.6-pro` | OpenCode Go | active | 2026-09-22 | Yes | Yes | text, image, audio, video | 1.05M | 29.9 | 0.435 / 0.87 / 0.003625 |
| **MiniMax M3.1 Flash**<br>`opencode-go/minimax-m3.1-flash` | OpenCode Go | active | 2026-10-19 | Yes (low/medium/high/xhigh/max) | Yes | text, image, video | 1M | 29.1 | 0.15 / 0.6 / 0.015 |
| **GPT-6 Luna**<br>`openai/gpt-6-luna` | OpenAI | active | 2026-09-22 | Yes (none/low/medium/high/xhigh/max) | Yes + structured | text, image, PDF | 1.05M | 27.9 | 0.1 / 0.5 / 0.01 † |
| **GPT-6 Luna**<br>`opencode-go/gpt-6-luna` | OpenCode Go | active | 2026-09-22 | Yes (none/low/medium/high/xhigh/max) | Yes + structured | text, image, PDF | 1.05M | 27.9 | 0.1 / 0.5 / 0.01 † |
| **GLM-5.3-Flash**<br>`opencode-go/glm-5.3-flash` | OpenCode Go | active | 2026-08-26 | Yes (low/high/max) | Yes + structured | text, image, video | 1M | 27.7 | 0.15 / 0.5 / 0.03 |
| **MiMo-V2.6-Flash Free**<br>`opencode/mimo-v2.6-flash-free` | Personal / OpenCode | active | 2026-09-22 | Yes | Yes | text, image, audio, video | 200K | 26.8 | Free |
| **MiMo-V2.6-Flash**<br>`opencode-go/mimo-v2.6-flash` | OpenCode Go | active | 2026-09-22 | Yes | Yes | text, image, audio, video | 1.05M | 26.8 | 0.14 / 0.28 / 0.0028 |
| **Hy4 flash Free**<br>`opencode/hy4-flash-free` | Personal / OpenCode | active | 2026-11-16 | Yes (none/high) | Yes | text, image | 1.05M | 24.3 | Free |
| **Hy4 flash**<br>`opencode-go/hy4-flash` | OpenCode Go | active | 2026-11-30 | Yes (none/high) | Yes + structured | text, image | 1.05M | 24.3 | 0.07 / 0.281 / 0.003 |
| **Nemotron 3.5 Super VL Free**<br>`opencode/nemotron-3.5-super-vl-free` | Personal / OpenCode | active | 2026-10-15 | Yes (none/minimal/low/medium/high/xhigh) | Yes | text, image | 1.05M | 13.6 | Free |
| **Nemotron 3.5 Lightning Free**<br>`opencode/nemotron-3.5-lightning-free` | Personal / OpenCode | active | 2026-08-11 | Yes | Yes + structured | text | 262K | 5.5 | Free |
| **Gemma 4 31B IT**<br>`google/gemma-4-31b-it` | Google | active | 2026-04-02 | Yes (none/thinking) | Yes + structured | text, image | 262K | 4.4 | Free |
| **Beam Contributor**<br>`opencode-go/beam-contributor` | OpenCode Go | active | 2026-12-01 | Yes (low/medium/high/xhigh/max) | Yes + structured | text | 1.05M | — | Free |
| **Big Pickle**<br>`opencode/big-pickle` | Personal / OpenCode | active | 2025-10-17 | Yes | Yes + structured | text | 200K | — | Free |
| **Deep Research Max Preview (Apr-21-2026)**<br>`google/deep-research-max-preview-04-2026` | Google | active | 2026-04-21 | Yes | Yes | text, image, video, audio, PDF | 1.05M | — | 2 / 12 / 0.2 † |
| **Deep Research Preview (Apr-21-2026)**<br>`google/deep-research-preview-04-2026` | Google | active | 2026-04-21 | Yes | Yes | text, image, video, audio, PDF | 1.05M | — | 2 / 12 / 0.2 † |
| **DeepSeek V4 Pro**<br>`opencode-go/deepseek-v4-pro` | OpenCode Go | active | 2026-04-24 | Yes (high/max) | Yes + structured | text | 1M | — | 0.66 / 1.98 / 0.022 |
| **Flint 40B Free**<br>`opencode/flint-40b-free` | Personal / OpenCode | active | 2026-10-21 | Yes (low/medium/high/xhigh/max) | Yes + structured | text | 262K | — | Free |
| **Gemini 3.1 Pro Preview Custom Tools**<br>`google/gemini-3.1-pro-preview-customtools` | Google | active | 2026-02-19 | Yes (low/medium/high) | Yes + structured | text, image, video, audio, PDF | 1.05M | — | 2 / 12 / 0.2 † |
| **Gemini 3.8 Flash**<br>`google/gemini-3.8-flash` | Google | active | 2026-09-02 | Yes (low/medium/high) | Yes + structured | text, image, video, audio, PDF | 1.05M | — | 0.75 / 3.75 / 0.075 |
| **Gemini Flash-Lite Latest**<br>`google/gemini-flash-lite-latest` | Google | active | 2026-07-21 | Yes (minimal/low/medium/high) | Yes + structured | text, image, video, audio, PDF | 1.05M | — | 0.3 / 2.5 / 0.03 |
| **Gemini Robotics-ER 2 Preview**<br>`google/gemini-robotics-er-2-preview` | Google | active | 2026-07-30 | — (minimal/low/medium/high) | — | — | — | — | 1 / 5 / 0.1 |
| **GPT-5.4 mini**<br>`openai/gpt-5.4-mini` | OpenAI | active | 2026-03-17 | Yes (none/low/medium/high/xhigh) | Yes + structured | text, image | 400K | — | 0.75 / 4.5 / 0.075 |
| **GPT-5.5 Pro**<br>`openai/gpt-5.5-pro` | OpenAI | active | 2026-04-23 | Yes (medium/high/xhigh) | Yes + structured | text, image, PDF | 1.05M | — | 30 / 180 / 0 † |
| **GPT-6 Astra Healthcare**<br>`openai/gpt-6-astra-healthcare` | OpenAI | active | 2026-11-24 | Yes (low/medium/high/xhigh/max) | Yes + structured | text, image, PDF | 1.05M | — | 10 / 50 / 1 † |
| **GPT-6 Cyber**<br>`openai/gpt-6-cyber` | OpenAI | active | 2026-11-05 | — (low/medium/high/xhigh/max) | — | — | — | — | 20 / 100 / 2 † |
| **GPT-6.2 Sol Healthcare**<br>`openai/gpt-6.2-sol-healthcare` | OpenAI | active | 2026-11-24 | Yes (low/medium/high/xhigh/max) | Yes + structured | text, image, PDF | 1.05M | — | 2 / 10 / 0.1 † |
| **GPT-Audio-1.5**<br>`openai/gpt-audio-1.5` | OpenAI | active | 2026-02-23 | — | — | — | — | — | 2.5 / 10 / 0 |
| **Iceman Contributor Free**<br>`opencode-go/iceman-contributor-free` | OpenCode Go | active | 2026-10-24 | Yes | Yes | text | 262K | — | Free |
| **Iceman Free**<br>`opencode/iceman-free` | Personal / OpenCode | active | 2026-11-06 | Yes | Yes | text | 262K | — | Free |
| **Kimi K3**<br>`opencode-go/kimi-k3` | OpenCode Go | active | 2026-07-16 | Yes (max) | Yes + structured | text, image, video | 1.05M | — | 3 / 15 / 0.3 |
| **LongCat-2.5**<br>`opencode-go/longcat-2.5` | OpenCode Go | active | 2026-11-02 | Yes | Yes | text, image | 1M | — | 0.3 / 1.2 / 0.006 |
| **Muse Spark 1.3 Contributor**<br>`opencode-go/muse-spark-1.3-contributor` | OpenCode Go | active | 2026-09-02 | Yes (minimal/low/medium/high/xhigh) | Yes + structured | text, image, video, PDF, audio | 1.05M | — | 0.1 / 0.2 / 0.002 |
| **Qwen3.7 Plus**<br>`opencode-go/qwen3.7-plus` | OpenCode Go | active | 2026-06-02 | Yes (none/high/max) | Yes | text, image, video | 1M | — | 0.4 / 1.6 / 0.04 † |
| **Qwen3.8 Flash**<br>`opencode-go/qwen3.8-flash` | OpenCode Go | active | 2026-08-26 | Yes (none/low/medium/xhigh) | Yes + structured | text, image, video | 1M | — | 0.15 / 0.47 / 0.016 |
| **Seaglass Alpha Free**<br>`opencode/seaglass-alpha-free` | Personal / OpenCode | active | 2026-11-26 | Yes (minimal/low/medium/high/xhigh/max) | Yes | text | 1.05M | — | Free |
| **SubQ Savant 1.4 Free**<br>`opencode/subq-savant-1.4-free` | Personal / OpenCode | beta | 2026-12-04 | Yes (low/high/max) | Yes + structured | text, image, PDF | 4.19M | — | Free |
| **Tidepool Alpha Free**<br>`opencode/tidepool-alpha-free` | Personal / OpenCode | active | 2026-11-18 | Yes (minimal/low/medium/high/xhigh/max) | Yes | text | 1.05M | — | Free |

## Notes and gaps

- **No models.dev entry:** Gemini Robotics-ER 2 Preview, GPT-6 Cyber, GPT-Audio-1.5. Capability and context cells are `—`; cost still comes from the OpenCode catalog.
- **No AA score:** stealth and alpha models, special harnesses (healthcare, cyber, audio, robotics, custom tools), and models AA has not scored. A dash is not a zero.
- **AA coverage:** 25 of 51 models have a score. Scores use the highest available setting and may refer to a specific release or effort label; check the AA source before treating them as like-for-like.
- **† Tiered pricing thresholds:** 100K (Claude Haiku 5.5); 200K (Grok 4.7, Deep Research Preview, Deep Research Max Preview, Gemini 3.1 Pro Preview Custom Tools); 256K (Qwen3.7 Plus); 272K (GPT-5.5 Pro, GPT-6 Astra Healthcare, GPT-6 Cyber, GPT-6 Luna, GPT-6.1 Terra, GPT-6.2 Sol Healthcare).
- **Catalog drift:** several entries changed between two reads during preparation. Treat this file as a dated snapshot, not live data.
- **Model IDs:** the code line under each name is the exact `provider/model` ID for OpenCode configuration.

## Sources

- OpenCode model catalog in this workspace (OpenCode v2.3.0), read 2026-12-04.
- [models.dev API](https://models.dev/api.json), read 2026-12-04 — capabilities, modalities, context, cost.
- [Artificial Analysis Intelligence Index v5.0.2](https://artificialanalysis.ai/leaderboards/models), read 2026-12-04 — intelligence scores. Attribution: Artificial Analysis.
