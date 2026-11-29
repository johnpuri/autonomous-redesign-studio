# 🚀 Automated Website Redesign & High-Value Concept Studio
## The Unified Master Production Blueprint
*Synthesized from Opus 4.6 (Core Extraction & Template Logic) & 6.2 Astra (System Architecture & Outreach Engineering)*

---

## 1. Executive Summary & Core Business Model

This blueprint powers an automated, high-margin **Private Website-Concept Studio** designed to modernize local and regional small businesses:
* **The Core Offer:** Instead of cold calling or sending generic text emails, we identify an undeniable mobile UX flaw on a local business's website (e.g. unreadable PDF menu on phones, buried emergency dispatch number, or missing booking bar). We build a clean, high-speed 1-page mobile concept and send the business owner a **side-by-side comparison image** (Current Flaw vs. Concept Fix) from a custom domain.
* **The Conversion Step:** We offer to launch the modern, mobile-first website live on their domain for a simple flat fee (**$1,500 – $3,500 all-inclusive**).
* **The Strategic Shift (Why this wins):**
  1. **No Contact-Form Spam:** We do *not* submit automated pitches through customer inquiry forms (which land with front-desk staff and trigger honeypots). We send direct, compliant B2B emails to verified business contacts.
  2. **Screenshot-First, Link-on-Request:** The first email contains an **inline CID comparison screenshot and ZERO external links**. Zero links ensures 99%+ inbox deliverability and eliminates phishing suspicions. The live hosted preview link is **only unlocked if the owner replies asking to see it**.
  3. **Deterministic Templates, Not Freeform AI Code:** The AI does *not* write arbitrary HTML/CSS from scratch. It extracts verified facts and injects them into battle-tested, modular **Astro SSG templates**.
  4. **Self-Hosted Security:** Runs on your dedicated **Lenovo Linux Server** using containerized PostgreSQL 17, `pg-boss`, isolated Playwright sandboxes, and local Astro builders.
  5. **Maximized Pre-Paid Credits:** High-end planning and coding are routed to your **OpenCode Go** subscription ($100 credit `deepseek-v4.1-flash`, $60 `glm-5.2`), while lead discovery is paced strictly within your **$85/month Apify Creator Plan**.

---

## 2. End-to-End System Architecture

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    STAGE 1: LEAD DISCOVERY & ACQUISITION                    │
│  • $85/mo Apify Creator Plan (Google Maps Scraper, 50–60 places/batch)      │
│  • Target: Dentists, Restaurants, Salons, Home Contractors, Auto Repair     │
│  • Cost Optimization: Disable reviews, photos & posts (cuts costs 5x)       │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
┌──────────────────────────────────────▼──────────────────────────────────────┐
│                  STAGE 2: IDENTITY DEDUPE & ELIGIBILITY                      │
│  • Lenovo Server: Canonical domain resolution, phone normalization (E.164)   │
│  • Deterministic Check against PostgreSQL Global Suppression Ledger         │
│  • Filter out franchise chains, enterprise networks, and parked domains    │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
┌──────────────────────────────────────▼──────────────────────────────────────┐
│                  STAGE 3: PLAYWRIGHT MOBILE AUDIT & CAPTURE                 │
│  • Network-Isolated Chromium sandbox simulates iPhone 14 (390 x 844 px)     │
│  • Detects Vertical Flaws:                                                  │
│    - Restaurants: Unreadable PDF menu link (forces pinch & zoom on mobile)   │
│    - Salons: Missing mobile appointment booking button                      │
│    - Dentists/Trades: Emergency phone buried > 1,500px down past fluff      │
│  • Captures 390px mobile screenshot crop                                    │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
┌──────────────────────────────────────▼──────────────────────────────────────┐
│                  STAGE 4: FACT LIBRARIAN & ASTRO BUILDER                     │
│  • Local Cheerio/Python extracts ground-truth DOM facts (Hours, Phone, Menu)│
│  • OpenCode Go DeepSeek V4.1 Flash ($100 tier) generates strict ConceptSpec │
│  • Astro SSG compiles 100% static HTML/CSS in < 500ms (zero runtime JS)     │
│  • Sharp/Python generates side-by-side comparison JPEG (~120 KB)            │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
┌──────────────────────────────────────▼──────────────────────────────────────┐
│       STAGE 5: OPERATOR MISSION CONTROL UI & METADATA TRACKER                │
│  • Web Dashboard (:3000/dashboard): Who to Send, Sent, Responded, Follow-Up │
│  • Visual Inspection: 390px mobile flaw vs modern concept fix review        │
│  • 1-Click Operations: Dispatch Email 1, Mint 14-Day JWT Link, Suppress     │
│  • Tracks full metadata, Apify budget consumption, and follow-up schedules  │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
┌──────────────────────────────────────▼──────────────────────────────────────┐
│                 STAGE 6: OUTBOX DISPATCH (SCREENSHOT-FIRST)                 │
│  • Custom domain mailer (SPF/DKIM/DMARC authenticated)                      │
│  • MIME multipart/related with inline CID image                             │
│  • ZERO external links or tracking pixels in Email 1                        │
│  • Asks: "Would you like me to send the working preview link?"              │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                      ┌────────────────┴────────────────┐
                      ▼                                 ▼
         [Reply: "Not interested / Stop"]      [Reply: "Yes, send it"]
                      │                                 │
         • Immediate Global Suppression        • OpenClaw alerts Operator
         • Never contact again                 • Mint 14-day tokenized URL
                                               • Send in-thread preview link
                                               • Offer $1,500 live rollout
```

---

## 3. Four-Stage Production Rollout Plan

| Stage | Duration | Focus & Objectives | Go / No-Go Milestone |
|---|---|---|---|
| **Phase 1: Lenovo Server Setup & Dry Run** | Days 1–3 | Deploy Docker Compose on Lenovo server (Postgres 17, `pg-boss`, Playwright sandbox, Caddy). Configure custom domain DNS (SPF, DKIM, DMARC). Run entirely in `SEND_MODE=draft`. | Server completes 10 automated mock runs end-to-end; MIME email test passes in Gmail and Outlook with inline CID image and zero external links. |
| **Phase 2: The Concierge Pilot** | Week 1 | Run one $2.00 Apify search (50 businesses in home metro). Generate 10 verified comparison images across restaurants, dentists, or salons. Manually review and send 5 emails/day. | At least 1 owner replies with interest or asks for the working preview. (Validates offer before scaling). |
| **Phase 3: Pipeline Automation** | Weeks 2–3 | Wire Apify webhooks into Lenovo server. Automate Playwright captures, Astro builds, and OpenClaw reply triage. Hermes enforces the $75 Apify monthly spend stop. | Pipeline operates with < 2 minutes of human review per approved lead. Zero duplicate sends or suppression breaches. |
| **Phase 4: Multi-Vertical Scaling** | Month 2+ | Scale from local metro to regional metros across 4 core verticals (Dentists, Restaurants, Salons, Trades). Send 20–25 reviewed emails/day. | 1 closed client ($1,500 – $2,500) covers all tooling, Apify credits, and server hosting for the entire year. |

---

## 4. Documentation Index in this Directory

The files in `/Users/johnpuri33/Desktop/John Docs/General/Business-Idea/` form a complete, production-ready system:

1. [**`00-MASTER-BLUEPRINT.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/00-MASTER-BLUEPRINT.md) — System architecture, pipeline flow, and executive rollout roadmap.
2. [**`01-SCOUT-APIFY-ACQUISITION.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/01-SCOUT-APIFY-ACQUISITION.md) — $85 Apify Creator budget optimization, Google Maps Scraper config, and webhook ledger.
3. [**`02-SCRAPER-FACT-LIBRARIAN.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/02-SCRAPER-FACT-LIBRARIAN.md) — Complete Python/Playwright scraping code, DOM fact extraction, and anti-hallucination ground truth.
4. [**`03-BUILDER-ASTRO-TEMPLATES.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/03-BUILDER-ASTRO-TEMPLATES.md) — Vertical template taxonomy (`restaurant`, `salon`, `dental`, `contractor`) and Astro SSG compilation engine.
5. [**`04-CAPTURE-COMPARISON-ENGINE.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/04-CAPTURE-COMPARISON-ENGINE.md) — Playwright mobile viewport capture (390px), vertical flaw detection (PDF menus, buried booking), and side-by-side CID image maker.
6. [**`05-HOSTING-PREVIEW-GATEWAY.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/05-HOSTING-PREVIEW-GATEWAY.md) — Lenovo Server / Cloudflare R2 tokenized preview gateway (14-day signed tokens, watermark disclosure banner, safe demo mode).
7. [**`06-OUTREACH-DELIVERABILITY.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/06-OUTREACH-DELIVERABILITY.md) — "Screenshot-First, Link-on-Request" email engine, DNS records, vertical swipe copy, and reply triage.
8. [**`07-LENOVO-SERVER-INFRASTRUCTURE.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/07-LENOVO-SERVER-INFRASTRUCTURE.md) — Production `docker-compose.yml`, PostgreSQL 17 schema, and Chromium network security rules.
9. [**`08-OPENCODE-GO-MODEL-ROUTING.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/08-OPENCODE-GO-MODEL-ROUTING.md) — OpenCode Go model orchestration ($100 DeepSeek V4.1, $60 GLM-5.2, MiMo Flash, free models) and Claude Code CLI launchers.
10. [**`09-AGENT-WORKFORCE-PLAYBOOKS.md`**](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/09-AGENT-WORKFORCE-PLAYBOOKS.md) — Standing operational playbooks for Claude Code CLI, Antigravity, Hermes, and OpenClaw.

---

## 5. Microservices Architecture & GitHub Repositories

The system is separated into decoupled, single-responsibility microservices running in Docker on the Lenovo Linux Server. Each service is hosted on GitHub under [`github.com/johnpuri`](https://github.com/johnpuri):

| Microservice | GitHub Repository | Primary Stack | Core Responsibility & Isolation |
|---|---|---|---|
| **00. Master Hub / Orchestrator** | [`johnpuri/autonomous-redesign-studio`](https://github.com/johnpuri/autonomous-redesign-studio) | Docker Compose, Caddy 2, Postgres 17 | Central coordinator, shared network topology, pg-boss task queue, and TLS ingress. |
| **01. Scout Service** | [`johnpuri/studio-scout-service`](https://github.com/johnpuri/studio-scout-service) | Python 3.11, FastAPI, asyncpg | Ingests Apify Google Maps runs, deduplicates domains/phones against suppression ledger, enforces $75 budget hard stop. |
| **02. Capture Service** | [`johnpuri/studio-capture-service`](https://github.com/johnpuri/studio-capture-service) | Node.js 22, Playwright, Sharp | Network-isolated Chromium sandbox (`pwuser`). Simulates iPhone 14 (390px), detects vertical flaws, and stitches comparison JPEGs. |
| **03. Builder Service** | [`johnpuri/studio-builder-service`](https://github.com/johnpuri/studio-builder-service) | Node.js 22, Astro SSG, LiteLLM | Integrates with OpenCode Go DeepSeek V4.1 ($100 tier) to generate typed `ConceptSpec` and compiles static Astro HTML in < 500ms. |
| **04. Outreach Service** | [`johnpuri/studio-outreach-service`](https://github.com/johnpuri/studio-outreach-service) | Node.js 22, Express, Nodemailer | Dispatches screenshot-first inline CID emails (zero external links), mints signed 14-day JWT preview links, and hosts the preview gateway. |

### Microservices Communication & Network Security
- **Core Internal Network (`core-net`):** Postgres 17 and pg-boss queue. No outbound public Internet egress permitted.
- **Edge Public Network (`edge-net`):** Caddy reverse proxy routing TLS traffic to Outreach Gateway (`:3000`) and Apify Webhook Ingress (`:8000`).
- **Sandbox Network (`outbound-only-net`):** Capture Service runs Playwright with egress to target business websites only, with strict blocking of local LAN and database subnets to prevent SSRF vulnerabilities.

