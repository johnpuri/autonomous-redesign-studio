# 📬 Agent 06: Outreach & Deliverability ("Revenue-Leak Proof First")
**Service:** [`services/outreach-service/server.js`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/outreach-service/server.js)  
**Model:** OpenCode Go `qwen3.7-plus` (Copy & OpenClaw Reply Triage)  
**Link Policy:** `OUTREACH_LINK_POLICY=zero_link` (default) or `direct_gated`

---

## 1. 4-Model Outreach Debate Verdict

| Approach | Pros | Cons | Verdict |
|---|---|---|---|
| **Spoofing Contact Forms as a Customer** | Zero domain setup | High CAPTCHA failure, lands with front desk, deceptive-solicitation risk | ❌ **Rejected** — never disguise outreach as a fake customer inquiry. |
| **Zero-Link CID Email 1 (`zero_link`)** | 99%+ inbox deliverability, zero phishing flags, visual proof inline | Requires owner to reply `"yes"` to unlock the 14-day preview link | ✅ **Primary Mode** during domain warm-up. |
| **Direct Preview Email (`direct_gated`)** | Zero friction for busy owners (instant click) | Higher spam-filter scrutiny if domain isn't warmed | ✅ **Optional Mode** after SPF/DKIM/DMARC warm-up. |
| **Honest Contact-Form Fallback** | Reaches businesses with no listed email | Lower response rate; skip any CAPTCHA | 🟡 **Last Resort Only** — clearly identify yourself as a web studio. |

---

## 2. Revenue-Leak Messaging (Not "Pretty Design")

Per `qwen3.7-plus` & [`boringmarketer/boring-marketing-skills`](https://github.com/boringmarketer/boring-marketing-skills) (`pitch-the-fix`):
- **Restaurants:** *"Your dinner menu opens as a 14MB PDF on phones, costing mobile diners before they book. Attached is a side-by-side comparison showing an instant mobile menu + 1-tap reservation button."*
- **Contractors / Dentists:** *"Your 24/7 phone number sits 1,800px down the mobile page with no tap-to-call bar—costing urgent calls every week. Here is a quick Before/After visual."*
- **Salons:** *"Clients on phones have to scroll past multiple sections just to find a booking button. Attached is a 390px comparison with a sticky Book Now bar."*

---

## 3. Compliance & DNS Checklist

1. **DNS:** Configure `MX`, `TXT (SPF)`, `CNAME (DKIM)`, and `TXT (_dmarc)` on your dedicated outreach domain.
2. **CAN-SPAM:** Every email includes your real name, physical mailing address (`SENDER_PHYSICAL_ADDRESS`), and an instant opt-out instruction (`Reply "no thanks"`).
3. **Idempotency & Suppression:** `outreach_messages.idempotency_key` guarantees a lead never receives duplicate Email 1 sends, and `global_suppression` blocks opt-outs across domain, email, phone, and `place_id`.
