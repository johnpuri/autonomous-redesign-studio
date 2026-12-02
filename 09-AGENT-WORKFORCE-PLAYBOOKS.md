# 🤖 Agent Workforce Playbooks & Multi-Agent Verdict

> **Operating Pattern:** **Duet Core (`Claude Code CLI` + `Hermes Agent`)**, coordinated by **Antigravity IDE** (`Gemini 4 Hydrogen`), monitored by **OpenClaw Agent**, and backed by **OpenCode Go** (`qwen3.8-flash`, `qwen3.7-plus`, `glm-5.3`, `kimi-k3.1-pro`).

---

## 1. Verdict: Duet vs. Dot vs. Muse vs. Grok Bot

One of the key questions in our 4-model debate was whether to use **Duet, Dot, Muse, Grok Bot, or another open-source multi-agent framework**:

| Option | What It Represents Here | Verdict for This Business |
|---|---|---|
| **Duet (Winner for Day-1)** | 2-agent lean loop: **Builder (`Claude Code CLI`) + QA/Ops Reviewer (`Hermes`)** | ✅ **Best for solo launch.** Fast iteration, zero coordination drift, easy to debug. |
| **Dot** | Single-agent / companion loop | ⚠️ Simpler, but misses independent QA & budget enforcement. |
| **Muse** | Heavy multi-agent swarm (5+ autonomous debating personas) | ❌ Overkill for daily ops; causes context drift and higher token burn. Use multi-model debate only for architecture decisions. |
| **Grok Bot / Google Duet AI** | Consumer X/Workspace assistants | ❌ Not pipeline orchestrators (note: `grok-4.7` is available inside OpenCode Go if you want an extra LLM voice). |
| **Open-Source Scale Upgrades** | `CrewAI`, `LangGraph`, `agency-agents`, `OpenOutreach` | 🟡 Optional once you exceed 10+ paying clients/month. |

---

## 2. Master Division of Labor

| Agent Worker | Role | Primary Model | Tooling / RepoHub Pack | Strict Boundary |
|---|---|---|---|---|
| **Claude Code CLI** | Full-Stack Builder & Maintainer | `qwen3.8-flash` / `kimi-k3.1-pro` | `rtk-ai/rtk`, `ui-ux-pro-max-skill`, `taste-skill` | Never sends live emails without operator signoff. |
| **Hermes Agent** | Acquisition Controller & QA Reviewer | `qwen3.7-plus` | `boring-marketing-skills`, `google-maps-scraper`, `Scrapling` | Enforces $75/mo Apify hard stop & 4-channel suppression. |
| **Antigravity IDE** | Studio Coordinator & Visual QA | **Gemini 4 Hydrogen** | Native IDE, Dashboard UI, Mermaid/Playwright | Verifies 390px mobile crops & zero-hallucination facts. |
| **OpenClaw Agent** | 24/7 Inbox Sentry & Reply Triage | `qwen3.7-plus` | Webhook/IMAP listener + Slack/Discord alerts | Never auto-sends preview links; writes opt-outs immediately. |
| **Architecture Auditor** | Security, SQL & SSRF Reviews | `glm-5.3` | `docker-compose.yml`, `init.sql` | Audits `capture-net` isolation & DNS SSRF guards. |

---

## 3. Playbook 1: Claude Code CLI (Implementation Engineer)

* **Models:** `qwen3.8-flash` (fast implementation), `kimi-k3.1-pro` (concurrency/bug audits).
* **Standing Mission:**
  1. Maintain `scout-service`, `capture-service`, `builder-service`, and `outreach-service`.
  2. Run `builder-service` template generation using `ui-ux-pro-max-skill` design tokens (no generic 2020 cards).
  3. Keep `SEND_MODE=draft` enabled during development and automated testing.
* **Example Directive:**
  ```bash
  OPENCODE_API_KEY="$OPENCODE_API_KEY" claude --model qwen3.8-flash -p \
    "Inspect services/builder-service/builder-runner.js and upgrade the restaurant vertical template to render a mobile-sticky 'Reserve / Order' bar and structured menu cards from facts.json."
  ```

---

## 4. Playbook 2: Hermes Agent (Scout, Scraper & Budget Guard)

* **Model:** `qwen3.7-plus` (qualification + problem-detection reasoning).
* **RepoHub Skills:** [`boring-marketing-skills`](https://github.com/boringmarketer/boring-marketing-skills) (`find-local-clients`), [`D4Vinci/Scrapling`](https://github.com/D4Vinci/Scrapling), [`omkarcloud/google-maps-scraper`](https://github.com/omkarcloud/google-maps-scraper).
* **Standing Mission:**
  1. In **Tier-0 ($0 Local)**, collect 10–20 leads/day from free Maps sources and submit to `POST /ingest/local`.
  2. In **Tier-1 (Apify)**, verify `budget_ledger` monthly spend `< $75.00` before launching any Apify run.
  3. Run `Scrapling` / `Crawl4AI` on homepage + `/contact` + `/menu` to build ground-truth `facts.json`.
* **Strict Boundary:** Cannot bypass `global_suppression` or launch Apify runs if monthly spend `>= $75.00`.

---

## 5. Playbook 3: Antigravity IDE (Studio Coordinator & Visual QA)

* **Model:** Native **Gemini 4 Hydrogen**.
* **Standing Mission:**
  1. Coordinate multi-step upgrades across `services/` and the Mission Control UI (`http://localhost:3000/dashboard`).
  2. Visually inspect 390px Before/After comparison JPEGs (`840x900`) to confirm the mobile revenue leak is unmistakable in 2 seconds.
  3. Verify Demo Mode forms intercept submissions safely and disclosure banners appear on every preview.

---

## 6. Playbook 4: OpenClaw Agent (Inbox Sentry & Reply Triage)

* **Model:** `qwen3.7-plus` (sentiment + objection drafting).
* **Standing Mission:**
  1. Classify every inbound email reply into `POSITIVE`, `QUESTION`, `NEGATIVE`, or `OOO`.
  2. For `NEGATIVE` ("stop", "no thanks", "remove"), immediately call `POST /api/leads/:id/suppress` to write all 4 channels (`domain`, `email`, `phone_e164`, `place_id`) into `global_suppression`.
  3. For `POSITIVE` or `QUESTION`, draft a concise reply quoting the `$1,500 – $3,500` flat-fee rollout and queue the 1-click `[Mint 14d Link]` action in Mission Control.
* **Strict Boundary:** **Never** sends preview links without human click approval.

---

## 7. Operator Mission Control UI (`/dashboard`)

Served by `outreach-service` at `http://localhost:3000/dashboard` (backed live by `/api/leads` and `/api/stats`):
1. **Who to Send:** Approved concepts with 390px comparisons ready for Email 1 dispatch.
2. **What Already Sent:** Active outbox tracking zero-link CID sends and timestamps.
3. **Who Responded:** Triaged owner replies with 1-click **Mint 14d Link** and **Mark Won**.
4. **Who to Follow Up:** Leads >3 business days old with no reply yet.
