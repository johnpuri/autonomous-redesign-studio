# 🌐 Hosting & Preview Gateway: Secure Tokenized Demonstrations
**Component:** `Agent 05: Hosting & Preview Gateway`
**Infrastructure:** Lenovo Linux Server (Caddy / Node Gateway) or Cloudflare R2 Private Bucket
**Domain:** `https://previews.yourconceptstudio.com`

---

## 1. Why We Replaced Free Vercel/Netlify Subdomains

> [!WARNING]
> Opus 4.6 suggested creating hundreds of automated projects on free Vercel accounts (`businessname-preview.vercel.app`). 
> **Vercel's Terms of Service strictly forbid programmatic multi-tenant client site generation on Hobby plans.** Mass-deploying unsolicited client demos triggers automated abuse detection and will ban your account.

### The Professional Production Architecture
* All concepts are hosted under a **single branded studio domain**:
  `https://previews.yourconceptstudio.com/v1/{business_id}?token={signed_token}`
* **Storage:** Static bundles stored in private local directory (`/srv/outreach/released/`) or Cloudflare R2 bucket.
* **Tokenized Access:** Previews require a 256-bit cryptographically signed token. Unauthenticated crawlers and Google bots are blocked with `X-Robots-Tag: noindex, nofollow`.
* **14-Day Expiration:** Links automatically expire after 14 days, creating polite urgency for the business owner.

---

## 2. Preview Gateway Server Code (Node.js / Express on Lenovo Server)

```typescript
// gateway/server.ts

import express from 'express';
import path from 'path';
import { Pool } from 'pg';

const app = express();
const db = new Pool({ connectionString: process.env.DATABASE_URL });
const RELEASED_DIR = '/srv/outreach/released/previews';

app.get('/v1/:orgId', async (req, res) => {
  const { orgId } = req.params;
  const token = req.query.token as string;

  if (!token) {
    return res.status(403).send('Access denied: Missing preview security token.');
  }

  // 1. Check PostgreSQL for valid, active preview grant
  const grantQuery = await db.query(`
    SELECT * FROM preview_grants 
    WHERE organization_id = $1 
      AND token = $2 
      AND is_revoked = false 
      AND expires_at > NOW()
  `, [orgId, token]);

  if (grantQuery.rows.length === 0) {
    return res.status(410).send(`
      <!DOCTYPE html>
      <html>
      <head><title>Preview Expired</title><meta name="robots" content="noindex" /></head>
      <body style="font-family: sans-serif; text-align: center; padding: 60px 20px; color: #334155;">
        <h2>This Concept Preview Has Expired</h2>
        <p>If you are the business owner and would like to reactivate this demonstration or request a quote, please reply to our email thread.</p>
      </body>
      </html>
    `);
  }

  // 2. Set strict privacy and security headers
  res.setHeader('X-Robots-Tag', 'noindex, nofollow, noarchive');
  res.setHeader('Content-Security-Policy', "default-src 'self'; style-src 'self' 'unsafe-inline' https://cdn.tailwindcss.com; script-src 'self' 'unsafe-inline' https://cdn.tailwindcss.com;");

  // 3. Serve the static Astro index.html
  const filePath = path.join(RELEASED_DIR, orgId, 'index.html');
  res.sendFile(filePath);
});

app.listen(3000, () => console.log('🚀 Preview Gateway listening on internal port 3000'));
```

---

## 3. Mandatory Watermarks & Safe "Demo Mode" Forms

Every hosted concept includes a top-fixed disclaimer banner:

```html
<aside class="concept-disclosure-banner" style="background:#fef3c7; border-bottom:1px solid #fcd34d; padding:8px 16px; font-size:12px; color:#92400e; display:flex; justify-content:space-between; align-items:center;">
  <span><strong>Private Demonstration Concept</strong> prepared for {{BUSINESS_NAME}} by Your Concept Studio. Unofficial preview.</span>
  <span style="font-family:monospace; font-size:10px;">Expires in 14 Days</span>
</aside>
```

### Safe Form Interception
All interactive form elements (booking forms, quote requests) are rendered in **Demo Mode**:
```javascript
document.querySelectorAll('form').forEach(form => {
  form.addEventListener('submit', (e) => {
    e.preventDefault();
    alert('This is an interactive concept preview! In the live version, this form securely routes directly to your business email and booking software.');
  });
});
```
This guarantees that random visitors or staff never accidentally submit live customer credit cards or private inquiries to an unverified demonstration link.
