# 🔍 Scout Agent: Apify Creator Acquisition & Budget Playbook
**Component:** `Agent 01: Scout & Lead Ingestion`
**Budget:** $85 / Month Apify Creator Plan
**Host:** Lenovo Linux Server / Inbound Webhook Listener

---

## 1. Golden Budget Rule: $85 is a Hard Ceiling, Not a Spending Target

> [!IMPORTANT]
> Never automate an unconstrained Apify Actor against your account. Without strict bounds, an Actor crawling deep social profiles or reviews can consume $85 in 48 hours.

We budget the $85 envelope across four strict allocations:

| Budget Allocation | Monthly Cap | Purpose & Bounds |
|---|---|---|
| **Discovery (Google Maps Scraper)** | **$45.00** | Run small, bounded batches (50–60 places per search) in targeted zip codes. Basic business fields only. |
| **Contact Fallback (Contact Details Scraper)** | **$20.00** | Run **only** on qualified businesses where the Lenovo local crawler failed to locate an official contact email. |
| **Calibration & Run Overhead** | **$10.00** | Test runs, actor start fees, and dataset export usage. |
| **Uncommitted Safety Reserve** | **$10.00** | **Emergency buffer.** Automation hard-stops at $75 committed spend. |
| **Total** | **$85.00** | **Zero overage permitted.** |

---

## 2. Choosing and Configuring the Right Apify Actors

### Actor 1: Google Maps Scraper (e.g., `compass/crawler-google-places`)
* **Cost Structure:** Typically ~ $4.00 – $6.00 per 1,000 places.
* **Configuration for Maximum Cost Efficiency (Disabling Bloat):**
  ```json
  {
    "searchStringsArray": [
      "Italian restaurant in Austin TX",
      "Nail salon in Austin TX",
      "Hair salon in Austin TX",
      "Emergency dentist in Austin TX",
      "HVAC contractor in Austin TX"
    ],
    "maxCrawledPlacesPerSearch": 60,
    "language": "en",
    "exportPlaceUrls": true,
    "scrapeReviews": false,        // CRITICAL: DISABLE REVIEWS TO SAVE 70% TOKENS/COST
    "scrapeImages": false,         // CRITICAL: DISABLE PHOTOS TO SAVE BANDWIDTH
    "scrapeQuestions": false,      // OFF
    "scrapePosts": false,          // OFF
    "allPlacesNoSearch": false,
    "maxAutomaticZoomOut": 0
  }
  ```
* **Yield Expectation:** 
  - 1 run of 60 raw places costs ~$0.25 – $0.35.
  - After filtering out franchises, no-website listings, and parked domains, expect **15–20 high-fit candidate domains**.

### Actor 2: Contact Details Scraper (Selective Fallback Only)
* **Crucial Rule:** Do **not** send raw Maps output into the Contact Details Scraper.
* First, your Lenovo server's internal crawler visits the website homepage, `/contact`, and `/about`.
* In over 65% of cases, the local script extracts the `info@`, `contact@`, or owner email **for $0.00**.
* **Only if** a site is high-fit, has a confirmed mobile friction flaw, but hides its email behind complex JS obfuscation, submit that single domain to Apify's Contact Scraper.

---

## 3. Python Lead Acquisition Script (Lenovo Server Runner)

```python
# agents/scout_apify.py

import os
import json
import requests
from apify_client import ApifyClient

APIFY_TOKEN = os.getenv("APIFY_TOKEN")
client = ApifyClient(APIFY_TOKEN)

def run_scout_batch(query: str, max_places: int = 60) -> list:
    """
    Execute a bounded Google Maps discovery run via Apify.
    Strictly enforces limits to preserve the $85 budget.
    """
    print(f"🚀 Launching bounded scout run for: '{query}' (Max {max_places} places)...")
    
    run_input = {
        "searchStringsArray": [query],
        "maxCrawledPlacesPerSearch": max_places,
        "language": "en",
        "scrapeReviews": False,
        "scrapeImages": False,
        "scrapeQuestions": False,
        "exportPlaceUrls": True,
        "maxAutomaticZoomOut": 0,
    }
    
    # Launch Actor: compass/crawler-google-places
    run = client.actor("compass/crawler-google-places").call(run_input=run_input)
    
    dataset_items = client.dataset(run["defaultDatasetId"]).list_items().items
    print(f"✅ Retrieved {len(dataset_items)} raw places from Apify.")
    
    qualified_leads = []
    for item in dataset_items:
        website = item.get("website")
        if not website:
            continue
            
        # Clean canonical domain
        domain = website.lower().replace("http://", "").replace("https://", "").replace("www.", "").split("/")[0]
        
        # Filter out common chains & aggregators
        if any(chain in domain for chain in ["yelp.com", "facebook.com", "instagram.com", "mcdonalds.com", "supercuts.com"]):
            continue
            
        lead = {
            "business_name": item.get("title"),
            "website": website,
            "canonical_domain": domain,
            "phone": item.get("phone"),
            "address": item.get("address"),
            "city": item.get("city"),
            "category": item.get("categoryName"),
            "raw_provenance": run["id"],
        }
        qualified_leads.append(lead)
        
    print(f"🎯 Qualified {len(qualified_leads)} clean domains ready for mobile audit.")
    return qualified_leads
```

---

## 4. Spend Tracking & Safety Circuit Breaker

Every 24 hours, Hermes Agent or a scheduled cron script queries the Apify API:
```bash
curl -s -H "Authorization: Bearer $APIFY_API_TOKEN" \
  https://api.apify.com/v2/users/me/usage/monthly
```

* **If current monthly usage >= $75.00:**
  1. Trigger Slack/Telegram Alert: *"Apify monthly budget cap reached ($75.00 / $85.00). Halting automated discovery."*
  2. Set `DISCOVERY_PAUSED = true` in PostgreSQL.
  3. No new scraper runs can fire until the billing cycle resets on the 1st of the month.
  4. The studio focuses 100% of its resources on fulfilling replies and closing paid redesign projects from the existing lead backlog.
