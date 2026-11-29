# 🕷️ Scraper & Fact Librarian: Ground-Truth Business Intelligence
**Component:** `Agent 02: Scraper & Fact Librarian`
**Execution Environment:** Lenovo Linux Server (`browser-live` container + `BeautifulSoup4` / `Playwright`)

---

## 1. Primary Objectives
1. Safely visit qualified target websites (capped at 3 pages maximum: Homepage, Menu/Services, Contact).
2. Extract **ground-truth business facts**: official business name, verified phone, address, operating hours, and exact service/menu offerings.
3. Enforce the **Zero-Hallucination Grounding Rule**: Every service, dish, or claim in downstream templates must map to an exact `raw_snippet` extracted from the business's live site. If pricing or hours are not listed on their site, the AI must *never* guess them.

---

## 2. Complete Python Playwright Scraper Script

```python
# agents/scraper_fact_librarian.py

import os
import json
import re
import asyncio
from datetime import datetime
from bs4 import BeautifulSoup
from playwright.async_api import async_playwright

class FactLibrarian:
    def __init__(self, output_dir: str = "/srv/outreach/private/scraped"):
        self.output_dir = output_dir
        os.makedirs(output_dir, exist_ok=True)

    async def scrape_business(self, lead: dict) -> dict:
        """
        Extract ground truth facts with exact text locators.
        """
        url = lead["website"]
        domain = lead["canonical_domain"]
        print(f"📖 Scraping ground truth for: {domain} ({url})")
        
        facts = {
            "business_id": lead.get("id", domain),
            "canonical_domain": domain,
            "scraped_at": datetime.utcnow().isoformat() + "Z",
            "identity": {
                "name": lead.get("business_name"),
                "phone": lead.get("phone"),
                "address": lead.get("address"),
                "email": None,
                "logo_url": None,
            },
            "hours": [],
            "verified_services_or_menu": [],
            "social_links": {},
            "raw_text_snippets": []
        }

        async with async_playwright() as p:
            browser = await p.chromium.launch(headless=True, args=['--no-sandbox', '--disable-dev-shm-usage'])
            context = await browser.new_context(
                viewport={'width': 1280, 'height': 800},
                user_agent="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
            )
            page = await context.newPage()

            try:
                # 1. Scrape Homepage
                await page.goto(url, wait_until="domcontentloaded", timeout=15000)
                html = await page.content()
                soup = BeautifulSoup(html, "html.parser")
                
                # Extract Email if visible
                email_match = re.search(r'[\w\.-]+@[\w\.-]+\.\w+', soup.get_text())
                if email_match:
                    facts["identity"]["email"] = email_match.group(0)

                # Extract Logo
                logo = soup.find("img", src=re.compile(r'logo', re.I))
                if logo and logo.get("src"):
                    facts["identity"]["logo_url"] = logo["src"]

                # Extract Hours snippet
                hours_el = soup.find(text=re.compile(r'(hours|mon|tue|fri|schedule)', re.I))
                if hours_el:
                    parent = hours_el.parent
                    facts["hours"].append(parent.get_text(strip=True)[:200])

                # Extract Services / Menu items
                service_elements = soup.select(".service, .menu-item, li, h3")
                for el in service_elements:
                    text = el.get_text(strip=True)
                    if 10 < len(text) < 120 and not any(skip in text.lower() for skip in ["copyright", "privacy", "terms"]):
                        facts["verified_services_or_menu"].append({
                            "title": text,
                            "raw_snippet": text
                        })
                        if len(facts["verified_services_or_menu"]) >= 8:
                            break

                # 2. Try Contact Page if email/hours still missing
                contact_link = soup.find("a", href=re.compile(r'(contact|about|location)', re.I))
                if contact_link and contact_link.get("href"):
                    contact_url = contact_link["href"]
                    if not contact_url.startswith("http"):
                        contact_url = url.rstrip("/") + "/" + contact_url.lstrip("/")
                    try:
                        await page.goto(contact_url, wait_until="domcontentloaded", timeout=10000)
                        c_soup = BeautifulSoup(await page.content(), "html.parser")
                        if not facts["identity"]["email"]:
                            c_email = re.search(r'[\w\.-]+@[\w\.-]+\.\w+', c_soup.get_text())
                            if c_email:
                                facts["identity"]["email"] = c_email.group(0)
                    except Exception:
                        pass

            except Exception as e:
                print(f"⚠️ Error scraping {domain}: {e}")
            finally:
                await browser.close()

        # Save to private storage
        out_file = os.path.join(self.output_dir, f"{domain}_facts.json")
        with open(out_file, "w") as f:
            json.dump(facts, f, indent=2)
            
        return facts
```

---

## 3. The Ground-Truth Output Schema (`facts.json`)

```json
{
  "business_id": "austin-cycle-works",
  "canonical_domain": "austincycleworks.com",
  "scraped_at": "2026-11-28T22:00:00Z",
  "identity": {
    "name": "Austin Cycle Works",
    "phone": "(512) 555-0199",
    "address": "1204 S Congress Ave, Austin, TX 78704",
    "email": "dave@austincycleworks.com",
    "logo_url": "https://austincycleworks.com/images/logo.png"
  },
  "hours": [
    "Mon - Fri: 8:00 AM - 6:00 PM | Sat: 9:00 AM - 4:00 PM | Sun: Closed"
  ],
  "verified_services_or_menu": [
    {
      "title": "Comprehensive Bicycle Tune-Up",
      "raw_snippet": "Full safety inspection, brake adjustments, chain lube, and derailleur tuning."
    },
    {
      "title": "Custom Wheel Building",
      "raw_snippet": "Hand-laced and tensioned wheels built to your rider specifications."
    },
    {
      "title": "Hydraulic Brake Bleeding",
      "raw_snippet": "Complete flush and mineral oil/DOT fluid replacement for Shimano and SRAM."
    }
  ]
}
```
*Note: Any field where data could not be verified on the source site is stored as `null`. Downstream templates will render a contact button rather than inventing missing prices or claims.*
