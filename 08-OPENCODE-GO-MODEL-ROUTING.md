# 🧠 OpenCode Go: Multi-Model Routing & High-Credit Optimization
**Infrastructure:** Local LiteLLM Proxy (`http://127.0.0.1:4000`) + Claude Code CLI
**Optimization Strategy:** High-Credit Models for Engineering/Specs paired with Free/Flash Models for Triage

---

## 1. Core Operating Principle: "Route by Task, Not by Stage"

> [!IMPORTANT]
> The single biggest efficiency saving is separating **changing the studio codebase** from **running a site through the studio**:
> * A new prospective business should **never** trigger an architecture or planning session.
> * Production Target: **1 paid model call per novel concept, 0 planner calls per page, and 0 model calls to determine whether a Playwright or axe-core test passed.**

---

## 2. OpenCode Go Model Portfolio & Roles

Your active OpenCode Go subscription at `http://127.0.0.1:4000` provides:

| Model Tier | Model Identifier | Class Parity | Pricing / Allowance | Assigned Studio Task |
|---|---|---|---|---|
| **High Reasoning** | `glm-5.2` | Claude Opus 4.8 | $60 Tier | **Lead Architect:** Authors `ConceptSpec` schemas, SQL migrations, and outbox rules. |
| **Independent Reviewer** | `muse-spark-1.3-contributor` | Claude Opus 4.8 | $60 Tier ($0.10 / $0.20) | **Safety Auditor:** Reviews concurrency, rollback paths, and webhook replay safety. |
| **High-Tier Coding** | `deepseek-v4.1-flash` | Claude Sonnet 4.6 | **$100 Credit Tier** ($0.15 / $0.60) | **Primary Workhorse:** Docker Compose, Playwright scripts, database migrations, and `ConceptSpec` generation. |
| **Specialist Coding** | `kimi-k2.7-code` | Claude Sonnet 4.6 | $60 Tier ($0.95 / $4.00) | **Difficult Bug Solver:** Transaction locks, race conditions, flaky browser workers. |
| **Large Context** | `minimax-m3` | Claude Sonnet 4.6 | $60 Tier ($0.30 / $1.20) | **Complex Site Extractor:** Multi-page deep context analysis. |
| **Alternative Coders** | `qwen3.7-plus`, `longcat-2.0`, `hy4` | Claude Sonnet 4.6 | $60 Tier | **Prequalified Fallbacks:** Used if DeepSeek or Kimi encounter temporary rate limits. |
| **Fast Subagents & Triage** | `mimo-v2.6-flash` | Claude Haiku 4.5 | $60 Tier ($0.14 / $0.28) | **Fast Utility & Subagent:** Inbound reply classification, DOM text summarization, subagent searches. |
| **Unlimited Free Utility** | `beam-free`, `iceman-contributor-free` | Claude Haiku 4.5 | **FREE (Unlimited)** | **Zero-Cost Batching:** Offline batch labeling, historical QA summaries, regression testing fixtures. |

---

## 3. Shell Aliases & Claude Code Configuration

Add the following optimized environment definitions to your `~/.zshrc`:

```bash
# --- OpenCode Go Multi-Model Engine for Claude Code ---
export ANTHROPIC_BASE_URL="http://127.0.0.1:4000"
export ANTHROPIC_AUTH_TOKEN="oc_sk_2e1410276421_u0otNUj-OFBRFSvWidQow5FMa259EnzI"

# Core Role Defaults
export ANTHROPIC_MODEL="deepseek-v4.1-flash"               # Default: High-credit $100 tier
export CLAUDE_CODE_SUBAGENT_MODEL="mimo-v2.6-flash"         # Fast $0.14 subagents
export CLAUDE_CODE_EFFORT_LEVEL="max"
export CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT="1"

# --- Explicit Task Launchers ---
alias claude-plan="claude --model glm-5.2"                 # Opus 4.8 Architecture & Schemas
alias claude-audit="claude --model muse-spark-1.3-contributor" # Opus 4.8 Safety/Rollback Review
alias claude-code="claude --model deepseek-v4.1-flash"     # Sonnet 4.6 Everyday Engineering ($100 pool)
alias claude-specialist="claude --model kimi-k2.7-code"    # Sonnet 4.6 Complex Bug Solver
alias claude-free="claude --model beam-free"               # Free Unlimited Utility
```
