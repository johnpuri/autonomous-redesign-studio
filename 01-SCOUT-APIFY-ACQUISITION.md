# 🔍 Agent 01: Scout — Apify Creator Plan ($500 Bonus) & Local CSV Acquisition
**Service:** [`services/scout-service/main.py`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/scout-service/main.py)  
**Plan Verified:** [Apify Creator Plan](https://apify.com/pricing/creator-plan) (`$1/mo × 6 mos` = `$6` total + **`$500` one-time bonus over 6 months**, `~$83.33/mo` pace)

---

## 1. Critical Apify Creator Plan Rule (Caught in Round 2 Audit)

> [!CAUTION]
> **Third-party Apify Store Actors (`compass/crawler-google-places`) are restricted on the Creator Plan.**  
> Per Apify's Creator Plan terms, you can **only run your own custom Actors** and **Apify's Universal Actors** (`tools for creators`).

### How We Turn That Into an Advantage
| Resource Included in Creator Plan | Hard Ceiling | How We Use It Efficiently |
|---|---|---|
| **Custom Actor Compute (64 GB RAM, 32 runs)** | `$500` bonus over 6 mos | Fork/wrap [`omkarcloud/google-maps-scraper`](https://github.com/omkarcloud/google-maps-scraper) (subject to license) OR Apify Universal Cheerio as **your own private Actor**. |
| **30 Datacenter IPs** | Included | Run initial Maps/HTML checks on Datacenter IPs first (`$0` proxy bandwidth burn). |
| **Google SERP Proxies** | Max `10,000 SERPs/mo` (`$2.50/1k`) | Low-cost discovery queries to collect candidate URLs + place IDs. |
| **Residential Proxies** | Max `10 GB/mo` (`$8/GB`) | Escalate **only** high-value failed scrapes; block images, fonts, and map tiles so 10GB lasts! |
| **Apify Unblocker** | Max `10,000 reqs/mo` (`$1.50/1k`) | Reserve for Cloudflare-protected sites if `D4Vinci/Scrapling` fails locally. |

---

## 2. Days 1–5 Pilot vs. Scaled Discovery

* **Days 1–5 (30-Lead Pilot, `$0–$15` Cap):** Start with manual CSV / [`boring-marketing-skills`](https://github.com/boringmarketer/boring-marketing-skills) (`find-local-clients`) + Universal Cheerio (`25` homepage checks, capped at `$15`) ingested via `POST /ingest/local`.
* **Month 2+ (Scaled Automation):** Trigger your private custom Actor only after passing the **Pre-Run Budget Guard** (`GET /budget/apify-preflight`), which checks `api.apify.com/v2/users/me/usage/monthly` **before** spending compute (not just inside `/webhooks/apify` after spend).

---

## 3. Canonical Normalization & 4-Channel Suppression

Every discovered business enters `organizations` in [`services/orchestrator/init.sql`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/orchestrator/init.sql):
1. Strip `http(s)://`, `www.`, paths, and query strings.
2. Drop chain/aggregator domains (`yelp.com`, `facebook.com`, `roto-rooter.com`, etc.).
3. Normalize phone numbers to E.164 (`+15125550123`).
4. Check `global_suppression` across all 4 keys (`domain`, `email`, `phone_e164`, `place_id`).
