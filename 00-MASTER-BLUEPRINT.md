# 🚀 Autonomous Website Redesign & Revenue-Leak Studio
## The Unified Master Production Blueprint (v2.1 — Final 5-Model Consensus)

> Synthesized from Rounds 1 & 2 across **`gpt-6.2-sol`** (AgentRouter), **`qwen3.7-plus`**, **`qwen3.8-flash`**, **`glm-5.3`**, **`kimi-k3.1-pro`** (OpenCode Go) + **Gemini 4 Hydrogen**, integrated with [`johnpuri/Open_Source_RepoHub`](https://github.com/johnpuri/Open_Source_RepoHub) and your **[Apify Creator Plan](https://apify.com/pricing/creator-plan) (`$500` bonus over 6 months)**.

![Conceptual Business Flow](./assets/01-conceptual-business-flow.png)

---

## 1. Executive Summary & Core Business Model

* **The Core Offer:** Find local businesses (HVAC, Dentists, Restaurants, Salons) losing mobile calls or bookings to broken websites, capture a **390px iPhone proof** of one verified conversion flaw, compile a fast mobile redesign from **real ground-truth facts**, and close **`$1,500 – $3,500` flat-fee launches** (`50%` upfront deposit — or `$997` intro case-study rate for your first 2–3 clients).
* **Apify Creator Plan Reality (`$1/mo × 6 mos` + `$500` one-time bonus):**
  - **Important Constraint:** Creator Plan restricts third-party Apify Store Actors (`compass/crawler-google-places` is blocked).
  - **Our Play:** Use **CSV / `boring-marketing-skills` + Universal Cheerio** (`$15` pilot cap) for Days 1–15; for Month 2+ scale, deploy **your own Custom Apify Actor** (wrapping `omkarcloud/google-maps-scraper` + `Scrapling`) funded by your `$500` bonus, guarded by a **pre-run** spend check (`GET /budget/apify-preflight`).
* **Outreach Policy (5-Model Consensus):**
  - **Email-First Hybrid:** Short, honest B2B email naming 1 verified mobile issue (A/B test plain text vs. 390px Before/After crop). Unlock the 14-day preview link on reply (`zero_link` default).
  - **Never Pose as a Fake Customer:** Only use a contact form manually if no email exists, clearly identified as your web studio.

---

## 2. End-to-End Architecture & Security Topology

![System Architecture](./assets/02-system-architecture.png)

```mermaid
flowchart LR
    A["Sources<br/>CSV Pilot ($0) or Custom Apify Actor ($500 Bonus)"] --> B["scout-service :8000<br/>Pre-Run Cap + 4-Key Suppression"]
    B --> C[("PostgreSQL 17 + init.sql<br/>Unified Schema")]
    B -->|"POST /capture (DNS SSRF Guard)"| D["capture-service :4010<br/>Playwright 390px + Sharp<br/>(ZERO DB Creds)"]
    D --> C
    C --> E["builder-service :4020<br/>OpenCode Go (qwen3.8-flash)"]
    E -->|"POST /capture + /stitch"| D
    D --> F["outreach-service :3000<br/>Dashboard + A/B Email + 14d JWT"]
    C --> F
```

---

## 3. Days 1–30 Execution Roadmap (Validate Before Scaling)

![End-to-End Developer Flow](./assets/03-end-to-end-developer-flow.png)

| Phase | Days | Focus & Actions | Exit Gate |
|---|---|---|---|
| **1. Pilot (30 Leads)** | Days 1–5 | Pick 1 trade + 1 city. Qualify 30 businesses via `boring-marketing-skills` / Universal Cheerio (`$15` cap). Build Astro preview + 390px proof. | 30 verified sites, 0 invented prices or phones. |
| **2. A/B Outreach** | Days 6–15 | Send 5–10 reviewed emails/workday (A/B test plain text vs. 390px crop) + 1 follow-up. | If 30 sends get 0 positive replies, fix list/offer—don't scale volume. |
| **3. First Close** | Days 16–30 | Mint 14-day JWT preview on reply, 10-min walkthrough call, quote `$1.5k–$3.5k` (`$997` starter optional), collect `50%` upfront. | Signed scope + cleared deposit. |
| **4. Scaled Studio** | Month 2+ | Boot full Lenovo Docker Compose + deploy Custom Apify Actor (`$500` bonus, Datacenter IPs first, pre-run spend guard). | `20–25` reviewed leads/day across 4 verticals. |

---

## 4. Complete Documentation Index

1. [`README.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/README.md) — Easy-to-explain overview, visual flowcharts, and developer quickstart.
2. [`00-MASTER-BLUEPRINT.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/00-MASTER-BLUEPRINT.md) — This document.
3. [`01-SCOUT-APIFY-ACQUISITION.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/01-SCOUT-APIFY-ACQUISITION.md) — Apify Creator Plan Custom Actor playbook + pre-run budget guard.
4. [`02-SCRAPER-FACT-LIBRARIAN.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/02-SCRAPER-FACT-LIBRARIAN.md) — Ground-truth extraction (`Scrapling`, `Crawl4AI`, Playwright).
5. [`03-BUILDER-ASTRO-TEMPLATES.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/03-BUILDER-ASTRO-TEMPLATES.md) — `ConceptSpec` generator (`qwen3.8-flash`) + `ui-ux-pro-max` templates.
6. [`04-CAPTURE-COMPARISON-ENGINE.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/04-CAPTURE-COMPARISON-ENGINE.md) — SSRF-isolated 390px capture + Sharp `840x900` stitcher.
7. [`05-HOSTING-PREVIEW-GATEWAY.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/05-HOSTING-PREVIEW-GATEWAY.md) — 14-day revocable JWT preview gateway.
8. [`06-OUTREACH-DELIVERABILITY.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/06-OUTREACH-DELIVERABILITY.md) — Revenue-leak emails, A/B testing, DNS & CAN-SPAM compliance.
9. [`07-LENOVO-SERVER-INFRASTRUCTURE.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/07-LENOVO-SERVER-INFRASTRUCTURE.md) — Docker Compose, `init.sql`, and local dev mode.
10. [`08-OPENCODE-GO-MODEL-ROUTING.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/08-OPENCODE-GO-MODEL-ROUTING.md) — AgentRouter (`gpt-6.2-sol`) + OpenCode Go (`qwen3.7-plus`, `qwen3.8-flash`, `glm-5.3`, `kimi-k3.1-pro`).
11. [`09-AGENT-WORKFORCE-PLAYBOOKS.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/09-AGENT-WORKFORCE-PLAYBOOKS.md) — Worker playbooks + Duet/Dot/Muse/Grok Bot verdict.
12. [`10-MULTI-MODEL-DEBATE-AND-REPOHUB-AUDIT.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/10-MULTI-MODEL-DEBATE-AND-REPOHUB-AUDIT.md) — Full Round 1 & Round 2 5-model debate synthesis.
