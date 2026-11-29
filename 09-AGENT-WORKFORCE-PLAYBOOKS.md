# 🤖 Agent Workforce Playbooks & Multi-Model Division of Labor
> **Autonomous Website Redesign & High-Value Concept Studio**  
> **Workforce Roster:** Codex CLI, Claude Code CLI, Antigravity, OpenCode Go, Hermes Agent, OpenClaw Agent  
> **Infrastructure:** Lenovo Linux Server + Operator Workstation

---

## 1. Master Division of Labor Matrix

| Agent | Core Specialty & Domain | Designated Primary Model | Secondary / Fallback Model | Exact Launch / Config Command |
|---|---|---|---|---|
| **Codex CLI** | **Chief System Architect & Edge-Case Verifier** | `gpt-6.2-astra` (AgentRouter) | `claude-opus-5` (AgentRouter) | `codex --model gpt-6.2-astra` |
| **Claude Code CLI** | **Implementation & Container Engineer** | `deepseek-v4.1-flash` (OpenCode Go - $100 pool) | `kimi-k2.7-code` ($60 pool) | `claude --model deepseek-v4.1-flash` |
| **Antigravity** | **Studio Lead, Astro Designer & Visual QA** | Gemini 2.5 Pro / `glm-5.2` (Opus class) | `muse-spark-1.3-contributor` | Native Antigravity IDE / Subagents |
| **OpenCode Go** | **Multi-Model Routing Engine** | Local LiteLLM Proxy (`:4000`) | Multi-tier model router | `litellm --port 4000 --config opencode.yaml` |
| **Hermes Agent** | **Acquisition Controller & Apify Budget Guard** | `mimo-v2.6-flash` ($0.14 / 1M) | `beam-free` (100% Free) | `hermes run --model mimo-v2.6-flash` |
| **OpenClaw Agent** | **Inbox Sentry & Inbound Reply Triage** | `mimo-v2.6-flash` ($0.14 / 1M) | `beam-free` (100% Free) | `openclaw listen --port 3000` |

---

## 2. Agent Operational Boundaries Diagram

```
                               OPERATOR CONSOLE
                                      │
          ┌───────────────────────────┴───────────────────────────┐
          ▼                                                       ▼
   [HIGH-LEVEL STRATEGY]                                   [EXECUTION & CODE]
   ┌───────────────────────┐                               ┌───────────────────────┐
   │ Codex CLI             │                               │ Claude Code CLI       │
   │ (gpt-6.2-astra / Opus)│                               │ (DeepSeek V4.1 Flash) │
   │ • System Architecture │                               │ • Docker Compose      │
   │ • Deliverability Specs│                               │ • Microservice Code   │
   │ • Edge-Case Audits    │                               │ • DB Migrations       │
   └──────────┬────────────┘                               └──────────┬────────────┘
              │                                                       │
              ▼                                                       ▼
   ┌───────────────────────┐                               ┌───────────────────────┐
   │ Antigravity           │ ◄───────────────────────────► │ OpenCode Go Gateway   │
   │ (Studio Lead & QA)    │                               │ (Local Proxy :4000)   │
   │ • Astro SSG Templates │                               │ • $100 DeepSeek Pool  │
   │ • Viewport 390px QA   │                               │ • $60 GLM/Muse Pool   │
   │ • Comparison Stitches │                               │ • Free Beam Fallbacks │
   └──────────┬────────────┘                               └──────────┬────────────┘
              │                                                       │
              ▼                                                       ▼
   ┌───────────────────────┐                               ┌───────────────────────┐
   │ Hermes Agent          │                               │ OpenClaw Agent        │
   │ (Apify Budget Guard)  │                               │ (Inbox Reply Sentry)  │
   │ • $85 Creator Plan    │                               │ • Zero-Link Outbox    │
   │ • $75 Hard Stop       │                               │ • Inbound Sentiment   │
   │ • Metro Pacing        │                               │ • 14-Day Token Alerts │
   └───────────────────────┘                               └───────────────────────┘
```

---

## 3. Playbook 1: Codex CLI (Chief System Architect)

* **Designated Models:**
  - **Primary:** `gpt-6.2-astra` (AgentRouter API via `https://agentrouter.org/v1/responses`)
  - **Secondary:** `claude-opus-5` / `claude-opus-4-8`
* **AgentRouter Wire Auth Headers:**
  - `Authorization: Bearer <AGENTROUTER_API_KEY>`
  - `User-Agent: codex_cli_rs/0.1.0`
  - `Originator: codex_cli_rs`
* **Standing Mission:**
  1. Author and maintain high-level architecture, threat models, and deliverability policies.
  2. Verify zero-link email deliverability patterns and MIME multipart/related structures.
  3. Formulate fail-safe rollback plans and migration verification scripts.
* **Strict Operational Boundaries:**
  - **No raw mass scraping:** Does not interact directly with Apify runs.
  - **No outbound customer communication:** Never dispatches live emails.
* **Launch & Example Directives:**
  ```bash
  # Launch Codex with Astra
  codex --model gpt-6.2-astra
  ```
  > *"Codex, review the 14-day tokenized preview gateway logic in `studio-outreach-service`. Verify that JWT signatures cannot be forged or replayed, and confirm that rate-limiting prevents scraping of unpublished client previews."*

---

## 4. Playbook 2: Claude Code CLI (Implementation Engineer)

* **Designated OpenCode Go Models:**
  - **Everyday Implementation:** `deepseek-v4.1-flash` (Utilizes your largest **$100 pre-paid credit pool**; Sonnet 4.6 class speed and coding prowess).
  - **Difficult Patches & Flaky Code:** `kimi-k2.7-code` ($60 pool; specialized coding logic).
  - **Fast Subagent File Exploration:** `mimo-v2.6-flash` ($0.14 / 1M tokens; high-speed background tasks).
* **Launch & Configuration:**
  ```bash
  # Configure OpenCode Go endpoint
  export ANTHROPIC_BASE_URL="http://127.0.0.1:4000"
  export ANTHROPIC_AUTH_TOKEN="oc_sk_2e1410276421_u0otNUj-OFBRFSvWidQow5FMa259EnzI"
  export ANTHROPIC_MODEL="deepseek-v4.1-flash"
  export CLAUDE_CODE_SUBAGENT_MODEL="mimo-v2.6-flash"

  # Launch
  claude --model deepseek-v4.1-flash
  ```
* **Standing Mission:**
  1. Write and maintain the microservices code: `scout-service/main.py`, `capture-service/index.js`, `builder-service/builder-runner.js`, and `outreach-service/server.js`.
  2. Maintain `docker-compose.yml`, Dockerfiles, PostgreSQL 17 schema migrations, and `pg-boss` job consumers.
  3. Ensure all tests run with `SEND_MODE=draft` before production signoff.
* **Strict Operational Boundaries:**
  - **No production email credentials:** Never has access to live SMTP passwords.
  - **No unconstrained scrapers:** Must obey Apify rate limits and mock test fixtures.
* **Example Directive:**
  > *"Claude, refactor `capture-service/index.js` so that if Playwright encounters a Cloudflare turnstile or bot gate on a target restaurant site, it immediately logs `STATUS=BLOCKED_BOT_GATE`, skips the screenshot, and marks the lead as unqualified without crashing."*

---

## 5. Playbook 3: Antigravity (Studio Lead, Designer & Visual QA)

* **Designated Models:**
  - **Orchestration & Tooling:** Native Antigravity IDE / DeepMind Agent Engine
  - **Design Schemas:** `glm-5.2` ($60 pool; Opus 4.8 class reasoning)
  - **Safety & Independent Review:** `muse-spark-1.3-contributor` ($60 pool)
* **Standing Mission:**
  1. Design and maintain the responsive Astro SSG vertical templates (`restaurant`, `salon`, `dental`, `contractor`).
  2. Enforce strict `ConceptSpec` schema compliance (zero hallucinated phone numbers, hours, or addresses).
  3. Audit 390px mobile viewport renders using deterministic Playwright checks and `axe-core` accessibility linters.
  4. Supervise side-by-side Sharp comparison generation (Current Broken Flaw vs. Redesign Fix).
* **Strict Operational Boundaries:**
  - Cannot output unstructured, unvalidated HTML/CSS. All output must compile through the Astro SSG engine.
* **Example Directive:**
  > *"Antigravity, review the mobile viewport screenshot for 'Lone Star Dental'. Ensure the emergency call bar is fixed to the bottom on iOS viewports and has contrast ratio > 4.5:1."*

---

## 6. Playbook 4: Hermes Agent (Acquisition & Budget Controller)

* **Designated Models:**
  - **Pacing & Analytics:** `mimo-v2.6-flash` ($0.14 / 1M) or `beam-free` (100% Free Unlimited)
* **Standing Mission:**
  1. Act as the strategic gatekeeper for the **$85/month Apify Creator Plan**.
  2. Validate bounding parameters on every Google Maps scrape batch (`maxPlaces: 50-60`, `scrapeReviews: false`, `scrapePhotos: false`).
  3. Monitor daily Apify compute unit consumption; trigger an automatic circuit breaker if monthly spend hits **$75.00**.
  4. Track funnel yield: Raw Leads -> Scouted -> Captured -> Built -> Sent -> Replied.
* **Strict Operational Boundaries:**
  - Cannot launch any Apify actor without confirming remaining monthly budget.
  - Cannot scrape outside verified commercial metro bounding boxes.
* **Example Directive:**
  > *"Hermes, inspect current Apify spend for November. If we have remaining budget under $75, queue a 50-place scrape for licensed dental practices in North Austin."*

---

## 7. Playbook 5: OpenClaw Agent (Inbox Sentry & Reply Assistant)

* **Designated Models:**
  - **Reply Classification:** `mimo-v2.6-flash` (Fast, low-cost sentiment classification in < 300ms)
  - **Batch Audit:** `beam-free` (Free unlimited)
* **Standing Mission:**
  1. Monitor incoming emails from business owners on the custom domain.
  2. Classify replies into strict action categories:
     - `POSITIVE_REQUEST_LINK` -> Owner said "Yes, send the preview" or "What does it look like?"
     - `NEGATIVE_OPT_OUT` -> Owner said "Unsubscribe", "Not interested", or "Remove me".
     - `QUESTION_PRICING` -> Owner asked "How much does this cost?"
     - `OUT_OF_OFFICE` -> Automatic autoresponder.
  3. Instantly write any negative reply to the PostgreSQL `suppression_ledger` (global permanent opt-out).
  4. Alert the operator immediately via Slack/Discord when an owner requests the preview link.
* **Strict Operational Boundaries:**
  - **Never sends links autonomously:** The operator must approve the dispatch of the 14-day tokenized preview link.
  - Suppression ledger writes are permanent and irrevocable.
* **Example Directive:**
  > *"OpenClaw, process the latest inbound email from 'info@oakridgedental.com'. If positive, generate a 14-day signed preview URL and ping the operator on Slack with the draft reply."*

---

## 8. OpenCode Go Multi-Model Optimization Cheat Sheet

When working with OpenCode Go on `http://127.0.0.1:4000`, use this reference table to optimize your spend against your $100 and $60 credit balances:

| Need | Recommended Model | Credit Balance | Notes |
|---|---|---|---|
| **Everyday coding & bug fixes** | `deepseek-v4.1-flash` | **$100 pool** | Highest capability per dollar; Sonnet 4.6 parity |
| **Complex architectural schemas** | `glm-5.2` | $60 pool | Opus 4.8 parity for mission-critical specs |
| **Safety & rollback reviews** | `muse-spark-1.3-contributor` | $60 pool | Independent perspective on database & outbox safety |
| **Tough concurrency / transaction bugs** | `kimi-k2.7-code` | $60 pool | Specialized in lock contention & race conditions |
| **High-volume triage & subagent searches** | `mimo-v2.6-flash` | $60 pool ($0.14) | Ultra-fast classifier & reply parser |
| **Offline batch analysis & summaries** | `beam-free` | **FREE Unlimited** | $0.00 cost for background jobs |
