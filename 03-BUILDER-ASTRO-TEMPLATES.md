# 🏗️ Builder Agent: Astro Vertical Templates & Spec Generation
**Component:** `Agent 03: Builder & Concept Generator`
**Model:** OpenCode Go `deepseek-v4.1-flash` ($100 Credit Tier)
**Frontend Framework:** Astro SSG v4 + Tailwind CSS (Zero Runtime JavaScript)

---

## 1. Primary Objectives
1. Take verified `facts.json` and generate an immutable, strictly typed `ConceptSpec` JSON.
2. Hydrate modular, pre-tested **Astro component templates** based on the business vertical.
3. Compile the static site locally in **< 500ms** with zero external network access during build time.

---

## 2. Multi-Vertical Template Taxonomy

Instead of generating arbitrary HTML from scratch, we maintain 4 battle-tested, mobile-first templates:

| Vertical Key | Target Businesses | Core Mobile Layout Elements |
|---|---|---|
| **`template-restaurant`** | Italian restaurants, Cafes, Pizzerias, Sushi bars, Pubs | • Native HTML mobile food & drink menu (replaces unreadable PDF).<br>• Sticky top **"Reserve a Table / Order Online"** CTA.<br>• Today's opening hours & 1-tap Google Maps directions. |
| **`template-salon`** | Nail salons, Hair stylists, Barbershops, Medical Spas | • High-end visual service cards with real extracted pricing.<br>• Sticky bottom **"Book Stylist / Appointment"** bar.<br>• Integration link placeholder for Vagaro, Booksy, or Square. |
| **`template-dental`** | Family dentists, Orthodontists, Cosmetic dentistry | • High-trust medical hero layout with doctor credentials.<br>• Prominent 1-tap **"Emergency Toothache Dispatch"** button.<br>• Simple 3-field appointment request form. |
| **`template-contractor`** | HVAC, Roofing, Plumbers, Electricians, Auto repair | • Sticky 1-tap **"Call 24/7 Dispatch"** mobile header.<br>• Clear emergency service checklist.<br>• Trust badges: "Licensed & Insured", "Locally Owned". |

---

## 3. The LLM `ConceptSpec` Generator (DeepSeek V4.1 Flash)

We use **`deepseek-v4.1-flash`** via our LiteLLM proxy (`http://127.0.0.1:4000/v1`). It takes the verified facts and produces the specification:

```python
# agents/builder_spec_generator.py

import json
import urllib.request

LITELLM_URL = "http://127.0.0.1:4000/v1/chat/completions"
HEADERS = {
    "Authorization": "Bearer oc_sk_2e1410276421_u0otNUj-OFBRFSvWidQow5FMa259EnzI",
    "Content-Type": "application/json"
}

def generate_concept_spec(facts: dict, vertical: str, observed_flaw: str) -> dict:
    prompt = f"""
    You are an expert mobile UX designer for local businesses.
    Generate a strictly typed JSON ConceptSpec for a modern, high-converting one-page website.
    
    CRITICAL RULES:
    1. Grounding: ONLY use the verified services, address, and phone number provided below.
    2. Tone: Clean, localized, professional.
    3. Output Format: Return JSON ONLY matching the schema.
    
    Observed Mobile Flaw: {observed_flaw}
    Vertical: {vertical}
    Verified Facts:
    {json.dumps(facts, indent=2)}
    """
    
    payload = {
        "model": "deepseek-v4.1-flash",
        "messages": [
            {"role": "system", "content": "You output valid JSON conforming to the ConceptSpec schema only."},
            {"role": "user", "content": prompt}
        ],
        "temperature": 0.2
    }
    
    req = urllib.request.Request(LITELLM_URL, data=json.dumps(payload).encode(), headers=HEADERS)
    with urllib.request.urlopen(req) as resp:
        result = json.loads(resp.read().decode())
        content = result["choices"][0]["message"]["content"]
        # Strip potential markdown formatting
        content = content.replace("```json", "").replace("```", "").strip()
        return json.loads(content)
```

---

## 4. Astro Static Component Template (`index.astro`)

```astro
---
// templates/restaurant/src/pages/index.astro
import spec from '../../spec.json';
---

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>{spec.business_name} | Concept Redesign</title>
  <meta name="robots" content="noindex, nofollow" />
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-stone-50 text-stone-900 font-sans antialiased pb-20">

  <!-- Unofficial Concept Watermark Banner -->
  <aside class="bg-amber-100 border-b border-amber-300 px-4 py-2 text-xs text-amber-900 flex justify-between items-center">
    <span><strong>Private Preview Concept</strong> prepared for {spec.business_name}. Unofficial demonstration.</span>
    <span class="font-mono text-[10px]">Expires in 14 Days</span>
  </aside>

  <!-- Sticky Top Mobile Action Bar -->
  <header class="sticky top-0 z-50 bg-white/95 backdrop-blur border-b border-stone-200 px-4 py-3 flex items-center justify-between shadow-sm">
    <div class="font-bold text-lg text-stone-800">{spec.business_name}</div>
    <a href={`tel:${spec.phone}`} class="bg-emerald-600 hover:bg-emerald-700 text-white font-semibold text-xs px-4 py-2 rounded-full shadow transition flex items-center gap-1">
      <svg class="w-3.5 h-3.5" fill="currentColor" viewBox="0 0 20 20"><path d="M2 3a1 1 0 011-1h2.153a1 1 0 01.986.836l.74 4.435a1 1 0 01-.54 1.06l-1.548.773a11.037 11.037 0 006.105 6.105l.774-1.548a1 1 0 011.059-.54l4.435.74a1 1 0 01.836.986V17a1 1 0 01-1 1h-2C7.82 18 2 12.18 2 4V3z"></path></svg>
      Call / Reserve
    </a>
  </header>

  <!-- Mobile Hero Section -->
  <section class="px-5 pt-8 pb-6 text-center">
    <span class="inline-block bg-emerald-100 text-emerald-800 text-[11px] font-bold px-2.5 py-1 rounded-full mb-3 uppercase tracking-wider">
      {spec.tagline || "Authentic Local Dining"}
    </span>
    <h1 class="text-3xl font-extrabold tracking-tight text-stone-900 mb-2">
      {spec.headline || `Welcome to ${spec.business_name}`}
    </h1>
    <p class="text-stone-600 text-sm max-w-md mx-auto mb-6">
      {spec.address} &middot; Open Today: {spec.hours_summary || "Check schedule"}
    </p>
    <div class="flex justify-center gap-3">
      <a href="#menu" class="bg-stone-900 text-white text-xs font-semibold px-5 py-2.5 rounded-lg shadow">
        View Mobile Menu &darr;
      </a>
      <a href={`tel:${spec.phone}`} class="bg-white border border-stone-300 text-stone-700 text-xs font-semibold px-5 py-2.5 rounded-lg">
        {spec.phone}
      </a>
    </div>
  </section>

  <!-- Mobile-Native Food & Drinks Menu (No Pinching PDF!) -->
  <section id="menu" class="px-4 py-6 max-w-lg mx-auto">
    <div class="border-b border-stone-200 pb-2 mb-4 flex justify-between items-center">
      <h2 class="text-lg font-bold text-stone-800">Popular Menu Selections</h2>
      <span class="text-xs text-stone-500">Mobile Fast-View</span>
    </div>
    
    <div class="space-y-3">
      {spec.menu_items && spec.menu_items.map((item) => (
        <div class="bg-white p-3.5 rounded-xl border border-stone-200 shadow-sm flex justify-between items-start">
          <div>
            <div class="font-semibold text-sm text-stone-900">{item.title}</div>
            <p class="text-xs text-stone-500 mt-0.5">{item.raw_snippet}</p>
          </div>
          {item.price && <span class="font-bold text-sm text-emerald-700 ml-3">{item.price}</span>}
        </div>
      ))}
    </div>
  </section>

  <!-- Sticky Bottom Quick Actions (Mobile Only) -->
  <nav class="fixed bottom-0 left-0 right-0 bg-white border-t border-stone-200 px-6 py-2.5 flex justify-around items-center shadow-lg z-50">
    <a href={`tel:${spec.phone}`} class="flex flex-col items-center text-xs font-medium text-emerald-600">
      <span class="text-base">&phone;</span> Call Now
    </a>
    <a href="#menu" class="flex flex-col items-center text-xs font-medium text-stone-600">
      <span class="text-base">&equiv;</span> Menu
    </a>
    <a href={`https://maps.google.com/?q=${encodeURIComponent(spec.address)}`} target="_blank" class="flex flex-col items-center text-xs font-medium text-stone-600">
      <span class="text-base">&#x1F4CD;</span> Directions
    </a>
  </nav>

</body>
</html>
```
