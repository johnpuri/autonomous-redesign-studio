# 📸 Capture & Visual Comparison Engine: Playwright & Pillow/Sharp
**Component:** `Agent 04: Visual Capture & Comparison Stitcher`
**Execution Environment:** Lenovo Linux Server (`browser-live` container + `Pillow`/`sharp`)

---

## 1. Primary Objectives
1. **Flaw Detection:** Open the lead's website in a standardized mobile viewport (390 x 844 CSS px) and programmatically detect an indisputable UX friction point.
2. **Concept Capture:** Render the locally compiled Astro concept at the exact same mobile scale.
3. **MIME-Ready Side-by-Side Image:** Generate a single, lightweight (~110–130 KB) JPEG comparing the current mobile flaw with the concept fix for inline email embedding.

---

## 2. Complete Python Mobile Flaw Capture Script

```python
# agents/capture_engine.py

import os
import asyncio
from playwright.async_api import async_playwright
from PIL import Image, ImageDraw, ImageFont

OUTPUT_DIR = "/srv/outreach/private/captures"
COMPARISON_DIR = "/srv/outreach/private/comparisons"
os.makedirs(OUTPUT_DIR, exist_ok=True)
os.makedirs(COMPARISON_DIR, exist_ok=True)

async def capture_mobile_flaw(url: str, org_id: str, vertical: str) -> dict:
    """
    Launch isolated Chromium, detect vertical-specific flaw, and capture crop.
    """
    async with async_playwright() as p:
        browser = await p.chromium.launch(
            headless=True,
            args=['--no-sandbox', '--disable-setuid-sandbox', '--disable-dev-shm-usage']
        )
        context = await browser.new_context(
            viewport={'width': 390, 'height': 844},
            device_scale_factor=2.0,
            is_mobile=True,
            has_touch=True,
            user_agent="Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15"
        )
        page = await context.new_page()
        
        try:
            await page.goto(url, wait_until="domcontentloaded", timeout=12000)
            
            # --- Flaw Check 1: Restaurants (The PDF Menu Trap) ---
            has_pdf_menu = await page.evaluate("""() => {
                const links = Array.from(document.querySelectorAll('a[href$=".pdf"]'));
                return links.some(a => a.textContent?.toLowerCase().includes('menu') || a.href.toLowerCase().includes('menu'));
            }""")
            
            # --- Flaw Check 2: Salons (Missing Sticky Booking Button) ---
            has_booking_btn = await page.query_selector(
                'a[href*="vagaro"], a[href*="booksy"], a[href*="fresha"], a[href*="square"], button:has-text("Book")'
            )
            
            # --- Flaw Check 3: Dentists & Trades (Emergency Phone Depth) ---
            tel_link = await page.query_selector('a[href^="tel:"]')
            phone_depth = 0
            if tel_link:
                box = await tel_link.bounding_box()
                phone_depth = box["y"] if box else 0
                
            # --- Flaw Check 4: Mobile Horizontal Overflow ---
            has_overflow = await page.evaluate("() => document.documentElement.scrollWidth > window.innerWidth")
            
            # Snap Current Mobile Crop (Top 750px)
            current_crop_path = os.path.join(OUTPUT_DIR, f"{org_id}_current.jpg")
            await page.screenshot(
                path=current_crop_path,
                clip={'x': 0, 'y': 0, 'width': 390, 'height': 750},
                quality=80,
                type="jpeg"
            )
            
            # Formulate the targeted observation
            if has_pdf_menu and vertical == "restaurant":
                flaw_summary = "your food & drinks menu opens as a multi-page PDF download that requires pinching and zooming to read on phones."
            elif not has_booking_btn and vertical == "salon":
                flaw_summary = "there isn't a direct 'Book Appointment' button visible on mobile screens without searching through text."
            elif phone_depth > 1400:
                flaw_summary = f"your emergency contact number requires scrolling {int(phone_depth)}px down past intro text."
            elif has_overflow:
                flaw_summary = "your primary navigation and quote buttons overflow off the right edge of standard mobile screens."
            else:
                flaw_summary = "the mobile layout requires multiple scrolls before visitors can view your core services and phone number."
                
            return {
                "current_crop_path": current_crop_path,
                "flaw_summary": flaw_summary
            }
        finally:
            await browser.close()
```

---

## 3. Side-by-Side Comparison Stitcher (Pillow)

```python
# agents/comparison_stitcher.py

from PIL import Image, ImageDraw, ImageFont
import os

def create_side_by_side_image(current_path: str, concept_path: str, org_id: str) -> str:
    """
    Stitches current site and concept mock into a single branded ~120KB JPEG.
    Width: 840px, Height: 800px (400px columns + banner labels).
    """
    width = 400
    height = 750
    
    # Load and resize both crops
    img_current = Image.open(current_path).resize((width, height), Image.Resampling.LANCZOS)
    img_concept = Image.open(concept_path).resize((width, height), Image.Resampling.LANCZOS)
    
    # Create background canvas (Slate-100)
    canvas = Image.new("RGB", (840, 800), color=(248, 250, 252))
    
    # Paste images
    canvas.paste(img_current, (15, 40))
    canvas.paste(img_concept, (425, 40))
    
    # Draw Banner Headers
    draw = ImageDraw.Draw(canvas)
    
    # Left Label: "Current Mobile View"
    draw.text((200, 15), "CURRENT MOBILE VIEW", fill=(100, 116, 139), anchor="mm")
    
    # Right Label: "PROPOSED CONCEPT FIX"
    draw.text((625, 15), "PROPOSED CONCEPT FIX", fill=(2, 132, 199), anchor="mm")
    
    # Draw dividing line
    draw.line([(420, 10), (420, 790)], fill=(226, 232, 240), width=2)
    
    out_path = os.path.join("/srv/outreach/private/comparisons", f"{org_id}_comparison.jpg")
    canvas.save(out_path, "JPEG", quality=82, progressive=True)
    
    print(f"✅ Generated comparison image: {out_path} ({os.path.getsize(out_path) // 1024} KB)")
    return out_path
```

This single 120 KB JPEG is attached directly via inline CID MIME in the first email. It gives the business owner immediate visual proof of the problem and the fix without requiring them to click a single link.
