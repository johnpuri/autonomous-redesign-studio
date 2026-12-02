# 📸 Agent 04: Capture & Visual Comparison Engine
**Service:** [`services/capture-service/index.js`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/capture-service/index.js)  
**Execution:** Stateless Express API (`:4010`) on `capture-net` + `outbound-only-net` (**Zero DB credentials**)

---

## 1. Fixing the Network Isolation Trap (`glm-5.3` + `kimi-k3.1-pro` Audit)

In v1, `capture-service` sat isolated on `outbound-only-net` with no HTTP server and no way to report captures back to `core-net`. In v2:
- `capture-service` remains **completely stateless with zero DB credentials** and no route to `core-net`.
- `scout-service` / `builder-service` call `POST http://capture-service:4010/capture` and `POST http://capture-service:4010/stitch` over the internal `capture-net`.
- Before Playwright navigates to any external URL, `assertSafePublicUrl()` performs DNS lookup and blocks RFC1918 private networks (`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`), `127.0.0.0/8`, and cloud metadata `169.254.0.0/16` (preventing SSRF and DNS rebinding).

---

## 2. Mobile Viewport Audit (iPhone 14: `390 x 844`)

`POST /capture` launches headless Chromium (`--no-sandbox`) and checks:
1. **`PDF_MENU` (Restaurants):** Detects `a[href$=".pdf"]` menu links that force mobile pinch-and-zoom.
2. **`MISSING_BOOKING` (Salons):** Checks above-the-fold booking links (`vagaro`, `booksy`, `fresha`, `square`, `Book`).
3. **`BURIED_PHONE` (Dentists/Contractors):** Checks if `a[href^="tel:"]` is missing or buried `> 1200px` down the page.
4. **Screenshot Crop:** Captures the top `390 x 750` mobile hero/CTA region (`_mobile_raw.jpg`).

---

## 3. Side-by-Side CID Comparison Stitcher

`POST /stitch` composites the current mobile crop (left, red badge) and the compiled redesign preview crop (right, emerald badge) into an `840 x 900` progressive JPEG (`~120 KB`) with SVG headers so business owners immediately see the revenue leak and the fix.
