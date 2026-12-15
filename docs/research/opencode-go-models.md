<!-- AI-generated documentation (not reviewed by a human) -->
# OpenCode Go Models: Research Notes

<!-- AI-generated documentation (not reviewed by a human) -->
**Status:** Source review complete on 2026-12-15. Model availability, prices,
allowances, and retention terms can change; verify the current catalog before
relying on a profile.
**Scope:** Select three distinct OpenCode Go chat models for the read-only
model-council subagents and identify fallback candidates.

## Findings

<!-- AI-generated documentation (not reviewed by a human) -->
- OpenCode Go costs $10/month; Go Plus costs $40/month; Go Teams costs
  $20/member/month. Go and Go Plus paid models share one allowance across
  models. The 5-hour limit is 20% of the monthly allowance, the weekly limit is
  50% and resets Monday at 00:00 UTC, and the monthly allowance resets each
  billing cycle. [G1]
- OpenCode selects a Go model with the format `opencode-go/<model-id>`; the
  current model list is published in the Go console and through the model-list
  endpoint. [G1][G2]
- The Go console lists Claude Haiku 5.5, GPT-6 Luna, and DeepSeek V4.1 Flash
  among its included models. On the observed list, Claude Haiku 5.5 is the only
  Anthropic model in Go. [G2]
- Workspace privacy settings apply to Go. DeepSeek V4.1 Flash and V4 Pro use a
  zero-data-retention agreement renewed monthly, currently valid through
  2026-12-31, and require **Global** under Regions. GPT-6 Luna has 30-day
  retention; Claude Haiku 5.5 also has 30-day retention. Hy4 flash and Qwen3.8
  Flash have 0-day retention. [G1]
- The Go console gives DeepSeek V4.1 Flash a larger monthly allowance than GPT-6
  Luna and Claude Haiku 5.5 on the observed page. Exact token prices and
  limits change with promotions and models. [G2]

## Selected models

<!-- AI-generated documentation (not reviewed by a human) -->
| Profile | Model ID | Reason | Retention and access |
| --- | --- | --- | --- |
| `council-one` | `opencode-go/deepseek-v4.1-flash` | Distinct provider and high allowance for proposal work | 0-day ZDR; requires Global region |
| `council-two` | `opencode-go/gpt-6-luna` | Distinct provider and low-cost model | 30-day retention |
| `council-three` | `opencode-go/claude-haiku-5-5` | Distinct provider; only Anthropic model on Go | 30-day retention |

<!-- AI-generated documentation (not reviewed by a human) -->
Fallback candidates are `opencode-go/hy4-flash` and
`opencode-go/qwen3.8-flash`, both listed with 0-day retention. Confirm the exact
IDs with the current catalog before switching a profile. If a model is
unavailable, Planner reports the failure and asks the user before using a
fallback.

## Verification notes

<!-- AI-generated documentation (not reviewed by a human) -->
- Check the current list with `opencode models` and the Go console.
- Verify workspace privacy settings for DeepSeek V4.1 Flash before relying on
  those profiles.
- Model names were kept out of proposal and blind-judging prompts; profiles
  configure models for the user and Planner, not for judge identity.

## Sources

<!-- AI-generated documentation (not reviewed by a human) -->
- [G1] OpenCode, [Go](https://opencode.ai/docs/go/), accessed 2026-12-15:
  pricing, shared limits, model-ID format, endpoints, privacy, and restricted
  model settings.
- [G2] OpenCode, [Go console](https://opencode.ai/console/go), accessed
  2026-12-15: included model list, displayed limits, and model availability.
- [G3] OpenCode, [Console models](https://opencode.ai/docs/console/models/),
  accessed 2026-12-15: list-price context for models also sold on Go.
