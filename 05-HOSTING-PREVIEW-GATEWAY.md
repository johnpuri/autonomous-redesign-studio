# 🌐 Agent 05: Hosting & Tokenized Preview Gateway
**Service:** [`services/outreach-service/server.js`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/outreach-service/server.js)  
**Domain:** `https://preview.yourdomain.com/preview/:token` (via Caddy 2 TLS)

---

## 1. Why Self-Hosted Tokenized Previews Beat Mass Free Vercel Deploys

Programmatically deploying hundreds of unsolicited client sites on hobby PaaS plans triggers automated abuse detection. Hosting static builds behind your own Caddy + Express gateway gives you:
- **Zero PaaS ban risk** and **$0 hosting overhead** on your Lenovo server.
- **Revocable 14-day JWT tokens** tracked in PostgreSQL `preview_grants` (`view_count`, `is_revoked`, `expires_at`).
- **`X-Robots-Tag: noindex, nofollow, noarchive`** headers so Google never indexes private concepts.
- **Built-in view tracking:** Every time a business owner opens the preview on their phone, `preview_grants.view_count` increments in Postgres and updates Mission Control.

---

## 2. Minting & Serving Previews

1. **Operator Mint (`POST /api/leads/:id/grant-preview`):** Signs a 14-day JWT (`{ orgId, slug, domain }`), inserts it into `preview_grants`, and returns `/preview/{token}`.
2. **Gateway Delivery (`GET /preview/:token`):** Verifies JWT signature, confirms `is_revoked = false AND expires_at > NOW()` in PostgreSQL, increments `view_count`, and serves `/released/{slug}/dist/index.html`.
3. **Mandatory Demo Safety:** Every preview displays the `Private Redesign Concept` disclosure banner and intercepts form submissions client-side.
