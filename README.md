# 🚀 Autonomous Website Redesign & High-Value Concept Studio
> **Enterprise Monorepo & Operational Blueprints**  
> Synthesizing Claude Opus 4.6 (Core Extraction & Template Logic) & 6.2 Astra (System Architecture & Outreach Deliverability)

---

## 🌟 Executive Overview
This monorepo powers an automated, high-margin **Private Website Concept Studio** designed to modernize outdated websites for local and regional businesses (Dentists, Restaurants, Salons, Contractors, Trades).

- **The Core Offer:** Instead of cold calling or spamming contact forms, we identify an undeniable mobile friction point (e.g. unreadable PDF menu on mobile, missing online booking button, or buried emergency dispatch phone number). We build a clean, modern, instant-loading 1-page Astro concept and send a **side-by-side comparison image** (Current Flaw vs. Redesign Fix) via custom domain email.
- **The Conversion Step:** Offer to roll out the modern site live on their domain for **$1,500 – $3,500 all-inclusive**.
- **Deliverability Rule:** Email 1 contains an **inline CID screenshot and ZERO external links**. Deliverability is 99%+, eliminating phishing flags. Working preview links are only unlocked when the owner replies asking to see them.
- **Hardware & Credits:** Hosted on a self-hosted **Lenovo Linux Server**, paced within an **$85/month Apify Creator Plan**, and powered by **OpenCode Go** credits ($100 DeepSeek V4.1 pool) and **AgentRouter 6.2 Astra**.

---

## 🤖 Workforce Division of Labor (Who Does What & Which Models)

| Agent Worker | Primary Role | Designated High-Credit Model | Tool / Environment | Standing Directive & Playbook |
|---|---|---|---|---|
| **Codex CLI** | **Chief System Architect** | `glm-5.2` (OpenCode Go - $60 pool) / `deepseek-v4.1-flash` | Codex CLI (Terminal via `:4000`) | Author deliverability specifications, high-level architectures, and zero-link inbox rules. |
| **Claude Code CLI** | **Full-Stack Implementation Engineer** | `deepseek-v4.1-flash` (OpenCode Go - **$100 pool**) | Claude Code CLI | Build and maintain Docker Compose, Playwright audit scripts, DB schemas, and microservice runners. |
| **Antigravity** | **Studio Lead, Visual QA & Mission Control UI** | **Native Google DeepMind Gemini Model** | Native Antigravity IDE | Author and verify responsive Astro SSG templates, supervise Sharp stitches, and orchestrate the Mission Control UI. |
| **OpenCode Go** | **High-Credit Model Routing Engine** | Local LiteLLM Proxy (`:4000`) | LiteLLM | Powers entire fleet using the $100 DeepSeek pool and $60 GLM/Muse/Kimi pools with $0 cash burn. |
| **Hermes Agent** | **Acquisition Controller & Apify Budget Guard** | `deepseek-v4.1-flash` (OpenCode Go - **$100 pool**) | Hermes CLI | Enforce $75 monthly Apify hard stop; pace 50-place Google Maps batches across metro targets. |
| **OpenClaw Agent** | **Inbox Sentry & High-IQ Reply Triage** | `deepseek-v4.1-flash` (OpenCode Go - **$100 pool**) | OpenClaw Server | Monitor incoming replies, triage sentiment, auto-update suppression ledger, alert operator on Slack/Discord. |

---

## 🎛️ Operator Mission Control UI & Metadata Tracker

Located at `http://localhost:3000/dashboard`, the Mission Control UI provides a single pane of glass for all lead metadata:
- **`Who to Send` (Drafts):** 1-click review of mobile Before/After comparison images before dispatching Email 1.
- **`What Already Sent` (Outbox):** Live tracking of delivered screenshot-first emails, zero external links, and sent timestamps.
- **`Who Responded` (Triage):** Categorized replies (Positive, Question, Opt-Out) with 1-click 14-day token minting and preview sending.
- **`Who to Follow Up`:** Identifies delivered emails > 3 business days old without replies for threaded follow-ups.
- **Complete Metadata:** Stores legal business name, E.164 phone, contact email, detected mobile flaw, comparison image path, deal scope ($1,500 – $3,500), preview view count, and fractional Apify cost per lead.

👉 **Read the full operational guides in [`09-AGENT-WORKFORCE-PLAYBOOKS.md`](./09-AGENT-WORKFORCE-PLAYBOOKS.md)**.

---

## 🛠️ Microservices Ecosystem

The platform is split into 4 independent microservices coordinated by the Orchestrator, each with its own repository:

```
                                  ORCHESTRATOR HUB
 ┌────────────────────────────────────────────────────────────────────────────────┐
 │ CADDY EDGE PROXY (:80, :443)                                                   │
 └─────────────────────────┬──────────────────────────────┬───────────────────────┘
                           │                              │
 ┌─────────────────────────▼────────┐             ┌───────▼───────────────────────┐
 │ MICROSERVICE 04: OUTREACH        │             │ MICROSERVICE 01: SCOUT        │
 │ • Tokenized 14-day gateway       │             │ • Ingests Apify Google Maps   │
 │ • Inline CID Screenshot Mailer   │             │ • $85 Budget circuit breaker  │
 └─────────────────┬────────────────┘             └───────────────┬───────────────┘
                   │                                              │
 ┌─────────────────▼──────────────────────────────────────────────▼───────────────┐
 │ POSTGRESQL 17 + PG-BOSS (Internal Core Network: No Internet Egress)            │
 └─────────────────▲──────────────────────────────▲───────────────────────────────┘
                   │                              │
 ┌─────────────────┴────────────────┐     ┌───────┴───────────────────────────────┐
 │ MICROSERVICE 03: BUILDER         │     │ MICROSERVICE 02: CAPTURE              │
 │ • Astro SSG compilation          │     │ • Playwright Chromium sandbox         │
 │ • OpenCode Go DeepSeek V4.1 spec │     │ • Detects PDF menus & mobile flaws    │
 └──────────────────────────────────┘     └───────────────────────────────────────┘
```

1. [**`studio-scout-service`**](https://github.com/johnpuri/studio-scout-service) — Apify webhook intake, phone normalization (E.164), and $75 spend stop.
2. [**`studio-capture-service`**](https://github.com/johnpuri/studio-capture-service) — Unprivileged Playwright sandbox (`pwuser`), iPhone 14 (390px) audit, and Sharp side-by-side stitcher.
3. [**`studio-builder-service`**](https://github.com/johnpuri/studio-builder-service) — OpenCode Go DeepSeek V4.1 `ConceptSpec` generator and Astro SSG compiler (< 500ms static HTML).
4. [**`studio-outreach-service`**](https://github.com/johnpuri/studio-outreach-service) — Screenshot-first inline CID mailer, signed 14-day JWT preview gateway, and reply triage.

---

## 📚 Complete Production Documentation Suite

| Document | Focus & Contents |
|---|---|
| [**`00-MASTER-BLUEPRINT.md`**](./00-MASTER-BLUEPRINT.md) | Executive system architecture, 4-stage rollout roadmap, and end-to-end pipeline flow. |
| [**`01-SCOUT-APIFY-ACQUISITION.md`**](./01-SCOUT-APIFY-ACQUISITION.md) | $85 Apify Creator plan optimization, Google Maps Scraper config, and lead deduplication. |
| [**`02-SCRAPER-FACT-LIBRARIAN.md`**](./02-SCRAPER-FACT-LIBRARIAN.md) | Ground-truth DOM fact extraction (Python Playwright/Cheerio) and anti-hallucination rules. |
| [**`03-BUILDER-ASTRO-TEMPLATES.md`**](./03-BUILDER-ASTRO-TEMPLATES.md) | Astro SSG templates for Restaurants, Salons, Dentists, and Contractors with live preview schemas. |
| [**`04-CAPTURE-COMPARISON-ENGINE.md`**](./04-CAPTURE-COMPARISON-ENGINE.md) | Playwright mobile (390px) flaw detector (PDF menus, buried booking/phone) and Sharp comparison maker. |
| [**`05-HOSTING-PREVIEW-GATEWAY.md`**](./05-HOSTING-PREVIEW-GATEWAY.md) | 14-day signed JWT preview gateway on Lenovo server with top confidential watermark banner. |
| [**`06-OUTREACH-DELIVERABILITY.md`**](./06-OUTREACH-DELIVERABILITY.md) | SPF/DKIM/DMARC DNS setup, MIME multipart/related CID generator, swipe copy, and reply handling. |
| [**`07-LENOVO-SERVER-INFRASTRUCTURE.md`**](./07-LENOVO-SERVER-INFRASTRUCTURE.md) | Complete Docker Compose stack, PostgreSQL 17 schema, security sandboxes, and backups. |
| [**`08-OPENCODE-GO-MODEL-ROUTING.md`**](./08-OPENCODE-GO-MODEL-ROUTING.md) | OpenCode Go routing guide ($100 DeepSeek V4.1 pool, $60 GLM-5.2 pool, free tier, shell aliases). |
| [**`09-AGENT-WORKFORCE-PLAYBOOKS.md`**](./09-AGENT-WORKFORCE-PLAYBOOKS.md) | Detailed operational playbooks, commands, models, and boundaries for Codex, Claude, Antigravity, Hermes, OpenClaw. |
