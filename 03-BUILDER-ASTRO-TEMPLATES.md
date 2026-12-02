# 🏗️ Agent 03: Builder — ConceptSpec & Astro Static Templates
**Service:** [`services/builder-service/builder-runner.js`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/builder-service/builder-runner.js)  
**Model:** OpenCode Go `qwen3.8-flash` (`OPENCODE_MODEL_BUILDER`)  
**Design Intelligence:** [`ui-ux-pro-max-skill`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) + [`taste-skill`](https://github.com/leonxlnx/taste-skill)

---

## 1. Architecture & Anti-Slop Design Rules

1. **Deterministic Templates, Not Unbounded AI Code:** `builder-service` calls `qwen3.8-flash` (configured via `OPENCODE_BASE_URL` and `OPENCODE_API_KEY` in `.env` — **never hardcoded**) to map verified `facts.json` into a strictly validated `ConceptSpec` JSON object.
2. **HTML Escaping & Schema Validation:** `validateConceptSpec()` and `escapeHtml()` sanitize all strings before rendering so untrusted scraped text can never inject scripts (`<script>`) into previews.
3. **4 Core Verticals:**
   - `restaurant`: Mobile-native food/cocktail menu (replaces pinch-zoom PDFs) + sticky Reserve CTA.
   - `salon`: Visual service cards + sticky bottom Book Appointment bar.
   - `dentist`: Emergency click-to-call bar + trust credentials + Demo Mode intake form.
   - `contractor`: Sticky 24/7 dispatch button + service checklist + Google Maps directions.
4. **Demo Mode Safety:** Every generated preview includes a top disclosure banner (`Private Redesign Concept`) and intercepts `<form>` submissions with a safe Demo Mode alert.

---

## 2. Running the Builder Endpoint

```bash
curl -X POST http://localhost:4020/build \
  -H "Content-Type: application/json" \
  -d '{
    "slug": "joes_plumbing_com",
    "leadFacts": {
      "title": "Joe'\''s Plumbing",
      "phone": "(512) 555-0123",
      "address": "123 Main St, Austin, TX",
      "vertical": "contractor",
      "observedFlaw": "Emergency phone buried 1,800px down mobile page"
    }
  }'
```

Compiles static preview output directly to `/released/{slug}/dist/index.html` and returns the SHA-256 `artifactHash`.
