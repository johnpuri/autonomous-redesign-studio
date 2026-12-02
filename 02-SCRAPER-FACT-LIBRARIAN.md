# 🕷️ Agent 02: Scraper & Fact Librarian — Zero-Hallucination Extraction
**Role:** Ground-Truth Business Intelligence  
**Primary Stack:** [`D4Vinci/Scrapling`](https://github.com/D4Vinci/Scrapling) + [`unclecode/crawl4ai`](https://github.com/unclecode/crawl4ai) ($0 RepoHub Upgrades) + Playwright Python fallback

---

## 1. Why We Replaced Paid Website Crawlers with `Scrapling` + `Crawl4AI`

Per our 4-model debate (`qwen3.7-plus` + `qwen3.8-flash`), paying Apify credits to scrape ordinary SMB websites wastes budget. Instead:
1. **Primary ($0):** Use **`D4Vinci/Scrapling`** (bypasses Cloudflare/anti-bot walls, native MCP server) or **`unclecode/crawl4ai`** (converts messy HTML into clean Markdown/JSON).
2. **Fallback:** Use fixed Python Playwright (`page = await context.new_page()`, `soup.find_all(string=...)`) for JS-rendered widgets.
3. **Zero-Hallucination Grounding Rule:** Every service, dish, phone number, or operating hour injected into downstream templates must map to a verified DOM snippet in `facts.json`. Missing prices remain omitted (`null`).

---

## 2. Fixed Python Playwright Extraction Snippet

```python
import json
import os
import re
from datetime import datetime, timezone
from urllib.parse import urljoin
from bs4 import BeautifulSoup
from playwright.async_api import async_playwright


async def scrape_business_facts(url: str, domain: str, business_name: str, phone: str = "", address: str = "") -> dict:
    facts = {
        "canonical_domain": domain,
        "scraped_at": datetime.now(timezone.utc).isoformat(),
        "identity": {"name": business_name, "phone": phone, "address": address, "email": None, "logo_url": None},
        "hours": [],
        "verified_services_or_menu": [],
    }

    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True, args=["--no-sandbox", "--disable-dev-shm-usage"])
        context = await browser.new_context(viewport={"width": 1280, "height": 800})
        page = await context.new_page()
        try:
            await page.goto(url, wait_until="domcontentloaded", timeout=15000)
            soup = BeautifulSoup(await page.content(), "html.parser")

            email_match = re.search(r"[\w.+-]+@[\w-]+\.[\w.-]+", soup.get_text(" "))
            if email_match:
                facts["identity"]["email"] = email_match.group(0).lower()

            logo = soup.find("img", src=re.compile(r"logo", re.I))
            if logo and logo.get("src"):
                facts["identity"]["logo_url"] = urljoin(url, logo["src"])

            for el in soup.select(".service, .menu-item, li, h3"):
                text = el.get_text(" ", strip=True)
                if 10 < len(text) < 120 and not any(w in text.lower() for w in ("copyright", "privacy", "terms")):
                    facts["verified_services_or_menu"].append({"title": text, "raw_snippet": text})
                    if len(facts["verified_services_or_menu"]) >= 8:
                        break
        finally:
            await context.close()
            await browser.close()

    os.makedirs("output/scraped", exist_ok=True)
    with open(f"output/scraped/{domain}_facts.json", "w") as f:
        json.dump(facts, f, indent=2)
    return facts
```
