# 🧠 OpenCode Go: High-Credit Fleet Multi-Model Routing
**Infrastructure:** Local LiteLLM Proxy (`http://127.0.0.1:4000`)  
**Core Strategy:** 100% High-Credit Fleet Allocation (Zero Low-Tier / Free Downgrades)  
**Credit Balances Utilized:** **$100 Credit Pool** (`deepseek-v4.1-flash`) + **$60 Credit Pool** (`glm-5.2`, `muse-spark-1.3-contributor`, `kimi-k2.7-code`, `minimax-m3`)

---

## 1. Operating Architecture: High-Credit Dominance

Every component of the studio—from system architecture and container engineering to Apify acquisition pacing and inbound email triage—is powered exclusively by your high-credit models in OpenCode Go:

```
                               OPENCODE GO ENGINE (:4000)
 ┌────────────────────────────────────────────────────────────────────────────────────────┐
 │ LITELLM ROUTING PROXY (http://127.0.0.1:4000/v1)                                       │
 └───────────────────────────┬────────────────────────────────┬───────────────────────────┘
                             │                                │
 ┌───────────────────────────▼──────────┐         ┌───────────▼───────────────────────────┐
 │ $100 CREDIT POOL                     │         │ $60 CREDIT POOL                       │
 │ • deepseek-v4.1-flash (Sonnet 4.6)   │         │ • glm-5.2 (Opus 4.8 Reasoning)        │
 │                                      │         │ • muse-spark-1.3 (Opus 4.8 Safety)    │
 │ Workhorse for:                       │         │ • kimi-k2.7-code (Specialist Coding)  │
 │ - Claude Code CLI Engineering        │         │ • minimax-m3 (Deep Context Extraction)│
 │ - Hermes Lead Scoring & Pacing       │         │                                       │
 │ - OpenClaw High-IQ Reply Triage      │         │ Workhorse for:                        │
 │ - Astro SSG ConceptSpec Generator    │         │ - Codex CLI System Architecture       │
 │                                      │         │ - Antigravity Template Design & QA    │
 │                                      │         │ - Complex Objection Handling Copy     │
 └──────────────────────────────────────┘         └───────────────────────────────────────┘
```

---

## 2. High-Credit Model Portfolio & Assignments

| Model Identifier | Credit Pool | Benchmark Class | Primary Studio Assignment |
|---|---|---|---|
| **`deepseek-v4.1-flash`** | **$100 Tier** | Claude Sonnet 4.6 | **Lead Engineer & Runtime Workhorse:** Full-stack coding, Playwright captures, Astro SSG builds, Hermes acquisition scoring, and OpenClaw inbound reply parsing. |
| **`glm-5.2`** | **$60 Tier** | Claude Opus 4.8 | **Chief Architect & Strategic Brain:** Codex CLI architectural blueprints, Antigravity design token specs, high-ticket objection handling copy. |
| **`muse-spark-1.3-contributor`** | **$60 Tier** | Claude Opus 4.8 | **Independent Safety & QA Auditor:** Viewport regression audits, transaction rollback safety, zero-link deliverability reviews. |
| **`kimi-k2.7-code`** | **$60 Tier** | Claude Sonnet 4.6 | **Specialist Patch Engineer:** Complex asynchronous concurrency, PostgreSQL transaction contention, browser race conditions. |
| **`minimax-m3`** | **$60 Tier** | Claude Sonnet 4.6 | **Deep Site Fact Librarian:** Ingests complex, messy, multi-page legacy websites into ground-truth business facts. |

---

## 3. Shell Aliases & Environment Configuration

Add the following configuration to your `~/.zshrc` to bind your tools to the high-credit OpenCode Go engine:

```bash
# --- OpenCode Go High-Credit Multi-Model Engine ---
export ANTHROPIC_BASE_URL="http://127.0.0.1:4000"
export ANTHROPIC_AUTH_TOKEN="oc_sk_2e1410276421_u0otNUj-OFBRFSvWidQow5FMa259EnzI"
export OPENAI_BASE_URL="http://127.0.0.1:4000/v1"
export OPENAI_API_KEY="oc_sk_2e1410276421_u0otNUj-OFBRFSvWidQow5FMa259EnzI"

# Core High-Credit Defaults
export ANTHROPIC_MODEL="deepseek-v4.1-flash"                 # $100 pool default
export CLAUDE_CODE_SUBAGENT_MODEL="deepseek-v4.1-flash"       # High-credit subagents
export CLAUDE_CODE_EFFORT_LEVEL="max"
export CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT="1"

# --- Dedicated High-Credit Task Launchers ---
alias claude-code="claude --model deepseek-v4.1-flash"       # $100 Pool: Everyday Implementation
alias claude-plan="claude --model glm-5.2"                   # $60 Pool: Opus 4.8 Architecture & Schemas
alias claude-audit="claude --model muse-spark-1.3-contributor"# $60 Pool: Opus 4.8 Safety/Rollback Review
alias claude-specialist="claude --model kimi-k2.7-code"      # $60 Pool: Tough Concurrency Bugs
alias codex-arch="codex --model glm-5.2"                     # $60 Pool: Codex System Architecture
```
