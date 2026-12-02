# 🚀 Autonomous Website Redesign & Revenue-Leak Studio

> **Explain it in 15 seconds:** Instead of cold-calling local businesses with generic pitches, we spot real mobile website leaks (broken call buttons, pinch-zoom PDF menus, buried booking), build a fast mobile redesign from their real business facts, prove the fix visually, and charge **`$1,500 – $3,500`** (`50%` upfront) to launch it live.

---

## ⚡ 1. Easy-to-Explain Flow (Follow the Arrows Left to Right)

![Conceptual Business Flow](./assets/01-conceptual-business-flow.png)

### How to Explain This to Anyone
1. **Find Local Businesses (`Step 1`):** Pick one trade + one city (e.g., HVAC or Dentists in Austin). Pull 30–60 local sites—using a free CSV / `boring-marketing-skills` on Day 1, or your **Custom Apify Actor** funded by your **`$500` Apify Creator Plan bonus**.
2. **Spot the Revenue Leak (`Step 2`):** Open each site on a virtual iPhone (`390px`) and catch one undeniable conversion flaw losing them customers today.
3. **Extract Ground Truth (`Step 3`):** Scrape only real facts (phone, hours, address, menu/services) via `Scrapling` / `Crawl4AI`—zero fake prices or AI hallucinations.
4. **Build Mobile Redesign (`Step 4`):** `qwen3.8-flash` hydrates a fast static Astro/Tailwind template and Sharp stitches a crisp `840x900` Before/After mobile image.
5. **Send Proof, Not Spam (`Step 5`):** Email the owner naming the exact mobile issue (A/B test plain text vs. the 390px crop). Only unlock the 14-day live preview link when they reply with interest.
6. **Launch & Collect (`Step 6`):** Walk them through the phone preview, collect a `50%` deposit (`$1,500–$3,500`, or `$997` starter rate for your first 2–3 case studies), and launch on their domain.

---

## 🏗️ 2. Developer System Architecture (Follow Data Across Security Boundaries)

![System Architecture](./assets/02-system-architecture.png)

```mermaid
flowchart LR
    A["Sources<br/>CSV Pilot ($0) or Custom Apify Actor ($500 Bonus)"] --> B["scout-service :8000<br/>Pre-Run Spend Check + 4-Key Suppression"]
    B --> C[("PostgreSQL 17 + init.sql<br/>Unified Schema")]
    B -->|"POST /capture (DNS SSRF Guard)"| D["capture-service :4010<br/>Playwright 390px + Scrapling<br/>(ZERO DB Creds)"]
    D --> C
    C --> E["builder-service :4020<br/>OpenCode Go (qwen3.8-flash)"]
    E -->|"POST /capture + /stitch"| D
    D --> F["outreach-service :3000<br/>Dashboard + Email A/B + 14d JWT"]
    C --> F
```

---

## 🔄 3. End-to-End 30-Day Developer Playbook & 5-Model Consensus

![End-to-End Developer Flow](./assets/03-end-to-end-developer-flow.png)

### Final Synthesis from 5 Live Frontier Models (`gpt-6.2-sol`, `qwen3.7-plus`, `qwen3.8-flash`, `glm-5.3`, `kimi-k3.1-pro` + Gemini 4 Hydrogen)
1. **Apify Creator Plan (`$1/mo × 6 mos` + `$500` Bonus) Strategy:** Because the Creator Plan restricts third-party Store Actors (`compass/crawler-google-places`), wrap [`omkarcloud/google-maps-scraper`](https://github.com/omkarcloud/google-maps-scraper) or Apify Universal Cheerio into **your own private Custom Actor**, use the `30` included Datacenter IPs first, block images/tiles to stay under the `10 GB/mo` residential cap, and always call `GET /budget/apify-preflight` **before** launching a run.
2. **Validate Before Scaling (`Days 1–30`):** Qualify 30 businesses in 1 trade + 1 metro first (`$0–$15` pilot cap). Send 5–10 reviewed emails/day A/B testing plain-text vs. the 390px crop. Close your first client (`50%` deposit) before turning on full Lenovo Docker automation.
3. **Honest Outreach Waterfall:** B2B email primary (SPF/DKIM/DMARC, mailing address, opt-out). Contact form manually **only** when no email exists and vendor inquiries fit—**never** pretend to be a customer.
4. **Duet Core Workforce:** Use **Codex CLI (`gpt-6.2-sol` via AgentRouter)** for architecture/strategy, **Claude Code CLI (`qwen3.8-flash` via OpenCode Go + `rtk`)** for fast implementation, **Hermes/OpenClaw (`qwen3.7-plus`)** for qualification & reply triage, **GLM-5.3 / Kimi K3.1 Pro** for SSRF/SQL/QA audits, and **Antigravity (`Gemini 4 Hydrogen`)** for orchestration & Visual QA.

---

## ⚡ 4. Developer Quickstart (Local Preview in 60 Seconds)

```bash
# 1. Copy env & preview Mission Control Dashboard immediately
cp services/orchestrator/.env.example services/orchestrator/.env
cd services/outreach-service && npm install && npm start
# Open http://localhost:3000/dashboard

# 2. Or boot the full Docker stack (Postgres 17 + init.sql + all 4 microservices + Caddy)
cd ../orchestrator
docker compose up -d --build
curl -s http://localhost:8000/budget/apify-preflight   # Verify pre-run budget guard
```

### Recommended `Open_Source_RepoHub` Boosters
```bash
brew install rtk && rtk init --global   # Cuts CLI token burn by 60-90%
pip install scrapling crawl4ai          # $0 anti-bot & Markdown website extraction
```

---

## 📚 5. Full Documentation & Service Index

| File / Service | Purpose |
|---|---|
| [`00-MASTER-BLUEPRINT.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/00-MASTER-BLUEPRINT.md) | Master strategy, architecture, and 30-day rollout plan |
| [`01-SCOUT-APIFY-ACQUISITION.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/01-SCOUT-APIFY-ACQUISITION.md) | Apify Creator Plan Custom Actor playbook + pre-run budget guard |
| [`02-SCRAPER-FACT-LIBRARIAN.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/02-SCRAPER-FACT-LIBRARIAN.md) | Ground-truth extraction (`Scrapling`, `Crawl4AI`, Playwright) |
| [`03-BUILDER-ASTRO-TEMPLATES.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/03-BUILDER-ASTRO-TEMPLATES.md) | `ConceptSpec` generator (`qwen3.8-flash`) + `ui-ux-pro-max` templates |
| [`04-CAPTURE-COMPARISON-ENGINE.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/04-CAPTURE-COMPARISON-ENGINE.md) | SSRF-isolated 390px capture + Sharp `840x900` stitcher |
| [`05-HOSTING-PREVIEW-GATEWAY.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/05-HOSTING-PREVIEW-GATEWAY.md) | 14-day revocable JWT preview gateway |
| [`06-OUTREACH-DELIVERABILITY.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/06-OUTREACH-DELIVERABILITY.md) | Revenue-leak copy, email A/B testing, DNS & CAN-SPAM compliance |
| [`07-LENOVO-SERVER-INFRASTRUCTURE.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/07-LENOVO-SERVER-INFRASTRUCTURE.md) | `docker-compose.yml`, `init.sql`, secrets & local dev mode |
| [`08-OPENCODE-GO-MODEL-ROUTING.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/08-OPENCODE-GO-MODEL-ROUTING.md) | AgentRouter (`gpt-6.2-sol`) + OpenCode Go routing & streaming client |
| [`09-AGENT-WORKFORCE-PLAYBOOKS.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/09-AGENT-WORKFORCE-PLAYBOOKS.md) | Worker playbooks + Duet/Dot/Muse/Grok Bot verdict |
| [`10-MULTI-MODEL-DEBATE-AND-REPOHUB-AUDIT.md`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/10-MULTI-MODEL-DEBATE-AND-REPOHUB-AUDIT.md) | Full Round 1 & Round 2 5-model debate synthesis |
| [`services/`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services) | Production microservice code (`scout`, `capture`, `builder`, `outreach`, `orchestrator`) |
