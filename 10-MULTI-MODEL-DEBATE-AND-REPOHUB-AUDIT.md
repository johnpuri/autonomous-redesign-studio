# 🧠 Multi-Model Debate & `Open_Source_RepoHub` Final Audit (Rounds 1 & 2)

> **Final Synthesis** across **5 live frontier models**: **`gpt-6.2-sol`** (AgentRouter via Codex CLI), **`qwen3.7-plus`**, **`qwen3.8-flash`**, **`glm-5.3`**, and **`kimi-k3.1-pro`** (OpenCode Go) + **Gemini 4 Hydrogen** (Antigravity Coordinator), cross-referenced against [`johnpuri/Open_Source_RepoHub`](https://github.com/johnpuri/Open_Source_RepoHub) and [Apify Creator Plan](https://apify.com/pricing/creator-plan).

---

## 1. Round 2 Breakthroughs (With Apify Creator Plan & `gpt-6.2-sol`)

### Discovery 1: Apify Creator Plan Restriction & How We Beat It
* **Verified Fact:** The Apify Creator Plan (`$1/mo × 6 months` = `$6` + **`$500` one-time bonus** over 6 months) **restricts Apify Store access**. Third-party Store Actors like `compass/crawler-google-places` cannot be relied on.
* **What You DO Get:** Your **own custom Actors** + Apify **Universal Actors**, `64 GB` RAM, `32` concurrent runs, `30` included Datacenter IPs, Residential proxies (`$8/GB`, max `10 GB/mo`), Google SERP proxies (`$2.50/1k`, max `10k/mo`), and Unblocker (`$1.50/1k`).
* **Model Debate Highlights:**
  - **`glm-5.3`:** *"The Store restriction is your moat—fork `omkarcloud/google-maps-scraper` into your own private Actor so the $500 bonus funds compute/proxies instead of Store margins."*
  - **`kimi-k3.1-pro`:** *"Watch proxy math: 10k SERPs ($25) + 10GB residential ($80) = $105/mo ($630 over 6 mos), which exceeds $500. Start on 30 Datacenter IPs, block images/fonts/tiles, and escalate only failed high-value jobs to Residential."*
  - **`gpt-6.2-sol`:** *"Don't burn the $500 bonus on bulk scraping before validating replies. Note that webhook budget checks trigger AFTER spend—always run a pre-run check (`GET /budget/apify-preflight`) and cap the first pilot at `$15`."*

### Discovery 2: Outreach Policy Debate (`gpt-6.2-sol` vs. `glm-5.3` vs. `qwen3.7-plus` vs. `kimi-k3.1-pro`)
* **`glm-5.3`** argued contact forms bypass email spam filters; **`gpt-6.2-sol`**, **`kimi-k3.1-pro`**, and **`qwen3.7-plus`** strongly pushed back: never pose as a customer on contact forms, and don't blindly assume inline CID images automatically beat plain text.
* **Final Winning Decision (`gpt-6.2-sol` Synthesis):**
  1. **Email-First Hybrid with A/B Test:** Start with a short, honest plain-text email naming **one verified mobile conversion flaw** (no fake "lost $X/week" math). **A/B test plain text vs. the 390px Before/After crop** on actual booked calls and replies.
  2. **Preview Link on Reply (or Warmed Direct Link):** Mint the 14-day preview link once the owner replies with interest (`OUTREACH_LINK_POLICY=zero_link` default, `direct_gated` optional).
  3. **Manual Contact Form Only When Needed:** If no business email is listed and vendor inquiries are appropriate, submit manually and clearly identified—never disguised as a customer.

### Discovery 3: Pricing & 30-Day Execution Order
* **`qwen3.7-plus`** warned `$3,500` cold is tough without case studies (`$997` intro rate helps close the first 2–3 testimonials); **`gpt-6.2-sol`** laid out the crisp **Days 1–30 sequence**:
  - **Days 1–5 (`$0–$15`):** Pick 1 trade (e.g. HVAC/Dental) in 1 metro, qualify 30 businesses via CSV / `boring-marketing-skills` + Universal Cheerio / Playwright, build reusable Astro templates with `ui-ux-pro-max`.
  - **Days 6–15 (`5–10 sends/day`):** Run the A/B email test with 1 polite follow-up. If 30 qualified sends produce 0 positive replies, fix the list or offer—do not scale volume.
  - **Days 16–30 (First Paid Client):** Walk interested owners through their 14-day phone preview, quote **`$1,500–$3,500` fixed-scope (or `$997` case-study starter) with 50% upfront deposit**. Only after closing client #1, turn on full Lenovo Docker + Custom Apify Actor scale.

---

## 2. Final `Open_Source_RepoHub` Integration Matrix

| Stage | RepoHub Project | Cost | Final Verdict |
|---|---|---|---|
| **Qualification & Copy** | [`boringmarketer/boring-marketing-skills`](https://github.com/boringmarketer/boring-marketing-skills) | `$0` | Use `find-local-clients` + `pitch-the-fix` from Day 1. |
| **Maps Discovery** | [`omkarcloud/google-maps-scraper`](https://github.com/omkarcloud/google-maps-scraper) | `$0` / Bonus | Use locally for 30-lead pilot; wrap as Custom Apify Actor for Month 2+ scale (subject to license). |
| **Site Fact Extraction** | [`D4Vinci/Scrapling`](https://github.com/D4Vinci/Scrapling) / [`unclecode/crawl4ai`](https://github.com/unclecode/crawl4ai) | `$0` | Pick one primary extractor (`Scrapling` for anti-bot, `Crawl4AI` for clean Markdown) + Playwright for 390px proof. |
| **Design Quality** | [`nextlevelbuilder/ui-ux-pro-max-skill`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) + [`taste-skill`](https://github.com/leonxlnx/taste-skill) | `$0` | Offline design tokens for high-converting Astro vertical templates. |
| **Token Cost Control** | [`rtk-ai/rtk`](https://github.com/rtk-ai/rtk) | `$0` | Mandatory local CLI proxy cutting token burn 60–90%. |
| **Diagrams** | [`tt-a1i/archify`](https://github.com/tt-a1i/archify) | `$0` | Architecture visuals & README clarity. |
