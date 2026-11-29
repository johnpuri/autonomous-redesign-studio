# 🤖 Agent Workforce Playbooks: High-Credit OpenCode Go Fleet
> **Autonomous Website Redesign & High-Value Concept Studio**  
> **All Agents Powered by High-Credit Models from OpenCode Go (`http://127.0.0.1:4000`)**  
> **Credit Pools Utilized:** **$100 Credit Pool** (`deepseek-v4.1-flash`) + **$60 Credit Pool** (`glm-5.2`, `muse-spark-1.3-contributor`, `kimi-k2.7-code`, `minimax-m3`)

---

## 1. Master High-Credit Division of Labor Matrix

Every agent in the workforce is assigned a high-credit model from OpenCode Go to ensure maximum reasoning, deep context comprehension, zero hallucination, and flawless code generation:

| Agent Worker | Role & Specialty | Primary High-Credit Model | Secondary / Specialist Model | Exact Command / OpenCode Config |
|---|---|---|---|---|
| **Codex CLI** | **Chief System Architect & Security Auditor** | `glm-5.2` (Opus 4.8 class — $60 pool) | `deepseek-v4.1-flash` ($100 pool) | `codex --model glm-5.2` (via `:4000`) |
| **Claude Code CLI** | **Full-Stack Implementation & Container Engineer** | `deepseek-v4.1-flash` (Sonnet 4.6 class — **$100 pool**) | `kimi-k2.7-code` ($60 pool) | `claude --model deepseek-v4.1-flash` |
| **Antigravity** | **Studio Lead, Visual QA & Mission Control UI** | **Native Google DeepMind Gemini Model** | Gemini 2.5 Pro / Flash Native Engine | Native Antigravity Workspace / IDE |
| **Hermes Agent** | **Acquisition Controller & Apify Budget Guard** | `deepseek-v4.1-flash` (Sonnet 4.6 — **$100 pool**) | `glm-5.2` (Opus 4.8 class — $60 pool) | `hermes run --model deepseek-v4.1-flash` |
| **OpenClaw Agent** | **Inbox Sentry, Intent Classifier & Objection Handler** | `deepseek-v4.1-flash` (Sonnet 4.6 — **$100 pool**) | `glm-5.2` (Opus 4.8 class — $60 pool) | `openclaw listen --model deepseek-v4.1-flash` |
| **OpenCode Go** | **Central High-Credit Routing Gateway** | Local LiteLLM Proxy on `127.0.0.1:4000` | Auto-routes across $100 & $60 pools | `litellm --port 4000 --config config.yaml` |

---

## 2. Agent Workforce Architecture Diagram

```
                             OPERATOR CONSOLE
                                    │
    ┌───────────────────────────────┴───────────────────────────────┐
    ▼                                                               ▼
 [HIGH REASONING & ARCHITECTURE]                        [DEEP EXECUTION & CODE]
 ┌─────────────────────────────────┐                    ┌─────────────────────────────────┐
 │ Codex CLI                       │                    │ Claude Code CLI                 │
 │ Model: glm-5.2 ($60 Pool)       │                    │ Model: deepseek-v4.1 ($100 Pool)│
 │ • System Topology & Ingress     │                    │ • Docker Compose Services       │
 │ • Zero-Link Deliverability      │                    │ • Playwright Audit Scripts      │
 │ • Security & Token Expiry       │                    │ • Database Migrations           │
 └────────────────┬────────────────┘                    └────────────────┬────────────────┘
                  │                                                      │
                  ▼                                                      ▼
 ┌─────────────────────────────────┐                    ┌─────────────────────────────────┐
 │ Antigravity                     │ ◄────────────────► │ OpenCode Go Gateway             │
 │ Model: Native DeepMind Gemini   │                    │ (Local Endpoint 127.0.0.1:4000) │
 │ • Astro SSG Vertical Templates  │                    │ • $100 Pool: DeepSeek V4.1      │
 │ • Mission Control UI Tracker    │                    │ • $60 Pool: GLM-5.2, Muse, Kimi │
 │ • Sharp Comparison Stitcher QA  │                    │ • Powers Claude, Hermes, OpenClaw│
 └────────────────┬────────────────┘                    └────────────────┬────────────────┘
                  │                                                      │
                  ▼                                                      ▼
 ┌─────────────────────────────────┐                    ┌─────────────────────────────────┐
 │ Hermes Agent                    │                    │ OpenClaw Agent                  │
 │ Model: deepseek-v4.1 ($100 Pool)│                    │ Model: deepseek-v4.1 ($100 Pool)│
 │ • Apify Google Maps Controller  │                    │ • Inbound Sentiment & Intent    │
 │ • Strict $75 Hard Stop Enforcer │                    │ • Objection Handling Copy       │
 │ • Yield & Conversion Analytics  │                    │ • 14-Day Preview Link Alerts    │
 └─────────────────────────────────┘                    └─────────────────────────────────┘
```

---

## 3. Playbook 1: Codex CLI (Chief System Architect)

* **Designated OpenCode Go Model:**
  - **Primary:** `glm-5.2` (Opus 4.8 class reasoning from your **$60 Credit Pool**).
  - **Secondary:** `deepseek-v4.1-flash` (Sonnet 4.6 class from your **$100 Credit Pool**).
* **Connection Endpoint:** `http://127.0.0.1:4000/v1`
* **Standing Mission:**
  1. Author and verify system architecture, threat models, and microservice contracts.
  2. Audit zero-link email deliverability patterns, MIME `multipart/related` headers, and DNS records (SPF, DKIM, DMARC).
  3. Validate database migration rollbacks and verify PostgreSQL 17 transaction isolation levels.
* **Strict Operational Boundaries:**
  - **No raw mass scraping:** Does not connect directly to Apify webhooks.
  - **No live customer outreach:** Never possesses production SMTP credentials.
* **Launch & Example Directives:**
  ```bash
  # Launch Codex via OpenCode Go proxy
  OPENAI_BASE_URL="http://127.0.0.1:4000/v1" codex --model glm-5.2
  ```
  > *"Codex, review `services/orchestrator/docker-compose.yml`. Verify that the Playwright container in `capture-service` is completely isolated from `core-net` to eliminate SSRF attack vectors against the PostgreSQL ledger."*

---

## 4. Playbook 2: Claude Code CLI (Full-Stack Implementation Engineer)

* **Designated OpenCode Go Models:**
  - **Everyday Implementation:** `deepseek-v4.1-flash` (Directly utilizes your largest **$100 Credit Pool**; Sonnet 4.6 parity with lightning execution speed).
  - **Tough Bugs & Contention:** `kimi-k2.7-code` ($60 pool; specialist coding model for transaction locks and async race conditions).
* **Launch Configuration:**
  ```bash
  # Set environment in ~/.zshrc or terminal session
  export ANTHROPIC_BASE_URL="http://127.0.0.1:4000"
  export ANTHROPIC_AUTH_TOKEN="oc_sk_2e1410276421_u0otNUj-OFBRFSvWidQow5FMa259EnzI"
  export ANTHROPIC_MODEL="deepseek-v4.1-flash"
  export CLAUDE_CODE_SUBAGENT_MODEL="deepseek-v4.1-flash"

  # Launch
  claude --model deepseek-v4.1-flash
  ```
* **Standing Mission:**
  1. Develop and maintain microservices: `scout-service`, `capture-service`, `builder-service`, and `outreach-service`.
  2. Implement Playwright mobile capture logic and Sharp comparison image stitching.
  3. Run all tests in `SEND_MODE=draft` before operator release.
* **Strict Operational Boundaries:**
  - Never sends live emails without manual operator override.
  - Works against mocked test leads until pipeline signoff.
* **Example Directive:**
  > *"Claude, implement the Sharp image stitcher in `capture-service/index.js` to combine the mobile before-and-after screenshots into an 840x900 JPEG with a high-contrast dark banner."*

---

## 5. Playbook 3: Antigravity (Studio Lead, Designer & Operator UI Architect)

* **Designated Models:**
  - **Primary Engine:** **Native Google DeepMind Gemini Model (Gemini 2.5 Pro / Flash)**
  - Runs in the native Antigravity IDE and subagent workspace with zero API credit depletion on OpenCode Go.
* **Standing Mission:**
  1. Author and refine responsive Astro SSG templates for target verticals:
     - `template-restaurant` (Instant mobile menu, zero pinch-and-zoom).
     - `template-salon` (Sticky booking button, service pricing grid).
     - `template-dental` (Emergency tap-to-call bar, insurance badges).
     - `template-contractor` (24/7 dispatch bar, instant estimate form).
  2. Enforce strict `ConceptSpec` schema validation (zero hallucinated addresses, phones, or hours).
  3. Perform visual regression audits on 390px iPhone viewports and enforce `axe-core` accessibility standards.
  4. Design, maintain, and supervise the **Operator Mission Control UI** (`http://localhost:3000/dashboard`), ensuring you have full visibility over who to send, what was sent, who responded, and follow-ups.
* **Strict Operational Boundaries:**
  - All web code must compile via Astro SSG (100% static HTML/CSS, zero runtime JS).
* **Example Directive:**
  > *"Antigravity, inspect the generated mobile preview for 'Austin Dental Arts'. Verify that the emergency phone button stays pinned above the mobile home indicator and has contrast ratio > 4.5:1."*

---

## 6. Playbook 4: Hermes Agent (Acquisition Controller & Apify Budget Guard)

* **Designated OpenCode Go Model:**
  - **Primary:** `deepseek-v4.1-flash` (Sonnet 4.6 class from your **$100 Credit Pool**).
  - **Strategic Planning:** `glm-5.2` (Opus 4.8 class from your **$60 Credit Pool**).
* **Standing Mission:**
  1. Act as the strategic data controller for the **$85/month Apify Creator Plan**.
  2. Pre-qualify search parameters before launching Apify runs (`maxPlaces: 50-60`, `scrapeReviews: false`).
  3. Enforce the hard circuit breaker: **Halt all scraping immediately if monthly spend hits $75.00**.
  4. Perform high-intelligence lead scoring: filter out national chains, multi-location franchises, and parked domains.
* **Strict Operational Boundaries:**
  - Cannot launch any Apify run without verifying remaining monthly compute budget.
* **Example Directive:**
  > *"Hermes, calculate the cost-per-qualified-lead for our North Austin dental batch. If remaining Apify budget is above $20, prepare the bounding box parameters for Round Rock."*

---

## 7. Playbook 5: OpenClaw Agent (Inbox Sentry & High-IQ Reply Assistant)

* **Designated OpenCode Go Models:**
  - **Primary:** `deepseek-v4.1-flash` (Sonnet 4.6 class from your **$100 Credit Pool**).
  - **Complex Objection Handling:** `glm-5.2` (Opus 4.8 class from your **$60 Credit Pool**).
* **Standing Mission:**
  1. Monitor custom domain inbound email webhooks 24/7.
  2. Perform high-IQ sentiment and intent classification on owner replies:
     - Detect genuine interest ("What does it look like?", "Can I see it?").
     - Identify pricing objections and draft tailored responses quoting the $1,500 – $3,500 fixed rollout scope.
     - Detect opt-out signals ("Stop", "Remove") and immediately trigger permanent suppression.
  3. Alert the operator on Slack/Discord with drafted responses and one-click token release buttons.
* **Strict Operational Boundaries:**
  - **Never sends links autonomously:** The operator must click `[APPROVE]` before the tokenized preview link is sent.
  - Opt-outs are written directly to the database suppression ledger and are irrevocable.
* **Example Directive:**
  > *"OpenClaw, read the reply from Dr. Sarah at Austin Smiles. She asked 'How much would it cost to switch our domain to this?'. Draft a professional reply explaining the $1,500 all-inclusive rollout and request operator approval."*

---

## 8. OpenCode Go High-Credit Model Allocation Guide

All tasks are strictly powered by your top credit pools:

| OpenCode Go Model | Credit Pool | Assigned Workforce Roles | Strengths & Capabilities |
|---|---|---|---|
| **`deepseek-v4.1-flash`** | **$100 Pool** | Claude Code CLI (Lead Engineer), Hermes Agent (Acquisition), OpenClaw (Reply Sentry), Builder Service | Sonnet 4.6 class coding, ultra-low latency, zero hallucination on structured data |
| **`glm-5.2`** | **$60 Pool** | Codex CLI (System Architect), Antigravity (Design Lead), Complex Objection Handling | Opus 4.8 class deep reasoning, multi-file architecture, high-IQ persuasive copy |
| **`muse-spark-1.3-contributor`** | **$60 Pool** | Antigravity (Safety Auditor, Viewport QA) | Independent perspective, state verification, edge-case vulnerability detection |
| **`kimi-k2.7-code`** | **$60 Pool** | Claude Code CLI (Specialist Coder) | Complex asynchronous concurrency, transaction isolation bugs, difficult patches |
| **`minimax-m3`** | **$60 Pool** | DOM Scraping & Complex Multi-Page Site Fact Extraction | Massive context window for digesting sprawling, legacy multi-page websites |

---

## 9. Operator Mission Control UI & Full Metadata Tracker

The system includes a dedicated, unified **Operator Mission Control Dashboard** served by `studio-outreach-service` at:
```
http://localhost:3000/dashboard (or https://preview.yourdomain.com/dashboard)
```

### 🎯 4 Core Workflow Views
The dashboard provides instant, single-click filtering across 4 operational states:
1. **`WHO TO SEND` (Draft & QA Queue):**
   - Vetted leads with compiled Astro concepts and stitched Before/After comparison images.
   - Shows recipient email, verified business phone, detected mobile flaw, and the 1-click **[DISPATCH SCREENSHOT EMAIL]** button.
2. **`WHAT ALREADY SENT` (Active Outbox Ledger):**
   - Leads where Email 1 (inline CID image, zero links) was delivered.
   - Shows exact sent timestamp, delivery status, SMTP message ID, and days elapsed.
3. **`WHO RESPONDED` (Inbound Reply Triage):**
   - Business owners who replied to the email.
   - Categorized by OpenClaw:
     - 🟢 **Positive ("Yes, send link"):** Shows drafted follow-up with 1-click **[MINT & SEND 14-DAY PREVIEW]** button.
     - 🟡 **Question ("How much?"):** Shows drafted scope response ($1,500 – $3,500 rollout) for operator signoff.
     - 🔴 **Opt-Out ("Not interested / Stop"):** Marked suppressed with zero follow-up allowed.
4. **`WHO TO FOLLOW UP` (Follow-Up Engine):**
   - Prospects sent Email 1 more than 3 business days ago with no reply.
   - 1-click **[DISPATCH THREADED FOLLOW-UP]** reminding them of the mobile flaw without sending links until interest is confirmed.

---

### 📊 Full Metadata Schema Tracked per Lead

Every record in PostgreSQL 17 stores complete lifecycle metadata accessible in the UI:

| Metadata Field | Data Type | Description |
|---|---|---|
| `id` | `UUID` | Unique primary key |
| `business_name` | `TEXT` | Legal or operating business name |
| `domain` | `TEXT` | Canonical root domain (e.g. `austindentistry.com`) |
| `vertical` | `ENUM` | `dentist`, `restaurant`, `salon`, `contractor`, `auto_repair` |
| `phone_e164` | `VARCHAR(20)` | E.164 normalized phone number |
| `contact_email` | `TEXT` | Verified owner or executive contact email |
| `mobile_flaw` | `TEXT` | Detected flaw (e.g. *Unreadable PDF menu link on phones*) |
| `flaw_crop_path` | `TEXT` | Local disk path to 390px mobile flaw screenshot |
| `redesign_crop_path`| `TEXT` | Local disk path to 390px modern Astro redesign screenshot |
| `comparison_img_path`|`TEXT` | Local disk path to Sharp stitched 840x900 comparison JPEG |
| `status` | `ENUM` | `SCOUTED`, `CAPTURED`, `BUILT`, `READY_TO_SEND`, `SENT`, `REPLIED`, `FOLLOW_UP_DUE`, `WON`, `SUPPRESSED` |
| `sent_at` | `TIMESTAMPTZ` | Timestamp when Email 1 was dispatched |
| `follow_up_due_at`| `TIMESTAMPTZ` | Timestamp when follow-up window opens (Default: `sent_at + 3 days`) |
| `reply_category` | `ENUM` | `POSITIVE`, `QUESTION`, `NEGATIVE`, `OOO`, `NONE` |
| `reply_snippet` | `TEXT` | Snippet of latest owner reply text |
| `preview_token` | `TEXT` | 14-day signed JWT token (minted only on positive reply) |
| `preview_views` | `INTEGER` | Number of times the business owner opened the preview |
| `deal_value_usd`| `INTEGER` | Fixed rollout scope ($1,500 – $3,500) |
| `apify_run_cost` | `DECIMAL(6,4)`| Fractional Apify compute cost spent acquiring this record |

