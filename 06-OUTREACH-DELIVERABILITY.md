# 📬 Outreach & Deliverability: "Screenshot-First, Link-on-Request"
**Component:** `Agent 06: Outreach & Reply Engine`
**Strategy:** Inline CID Screenshot Comparison (ZERO links in Email 1)
**Infrastructure:** Dedicated Custom Domain (e.g. `yourstudio.com`) + Transactional Mail Provider

---

## 1. Why the "Contact Form Pitch" Failed & Why Email Wins

> [!CAUTION]
> Opus 4.6 built outreach around submitting forms on business websites with Playwright.
> Submitting commercial sales pitches via public customer contact forms irritates receptionists, triggers honeypots/CAPTCHAs, and makes your link look like phishing.

Instead, we send **direct, hyper-personalized B2B emails** to verified business contacts:
* **The Deliverability Secret:** The first email contains **ZERO external links** and **ZERO tracking pixels**.
* The side-by-side comparison image is attached directly as an **inline CID (Content-ID) MIME image**. It renders locally in the recipient's email client.
* **The Permission Gate:** We ask: *"Would you like me to send the working preview link?"* When the owner replies *"Yes"*, they have explicitly requested the link, eliminating all spam risk.

---

## 2. Domain & DNS Authentication Setup

Set up the following records at your DNS registrar (Cloudflare / Namecheap) for your dedicated outreach domain:

| Record Type | Host | Example Value | Purpose |
|---|---|---|---|
| **MX** | `@` | `feedback-smtp.us-east-1.amazonses.com` (or Postmark/Google Workspace) | Receives inbound replies |
| **TXT (SPF)** | `@` | `v=spf1 include:spf.yourprovider.com ~all` | Authenticates your server IP |
| **CNAME (DKIM)** | `pm._domainkey` | `pm.domainkey.yourprovider.com` | Cryptographic signature proving integrity |
| **TXT (DMARC)** | `_dmarc` | `v=DMARC1; p=quarantine; rua=mailto:dmarc@yourdomain.com; adkim=r; aspf=r` | Instructs servers to quarantine spoofed mail |

---

## 3. High-Converting Swipe Copy Across Verticals

### A. Restaurant / Bar / Cafe (The PDF Menu Trap)
```text
Subject: Quick question about the dinner menu on [Restaurant Name]'s website

Hi [Name/Team],

I was checking your dinner menu on my smartphone and noticed it opens as a multi-page PDF download that requires pinching and zooming to read items and prices.

To show you how an instant mobile layout looks, I put together a quick side-by-side visual comparing your current menu setup on the left with a fast, mobile-native food & cocktail menu on the right (with a 1-tap table reservation button):

[ATTACHED INLINE IMAGE: mobile-comparison.jpg]

Would you like me to send over the working preview link?

Best regards,
John Puri · Studio Lead
Austin Web Concepts · 100 Congress Ave, Suite 200, Austin, TX 78701
Reply "no thanks" if you prefer not to hear from me again.
```

### B. Salons, Spas & Beauty (Nails, Hair, Aesthetics)
```text
Subject: Mobile appointment booking button on [Salon Name]'s website

Hi [Name/Team],

I was looking at your services on my phone and noticed there isn't a direct "Book Appointment" button on the mobile screen, so clients have to dig through the text or call during busy hours.

I put together a quick side-by-side visual comparing your current mobile setup on the left with a clean concept layout on the right featuring a sticky 1-tap booking bar:

[ATTACHED INLINE IMAGE: mobile-comparison.jpg]

Would you like me to send over the working preview link?

Best regards,
John Puri · Studio Lead
Austin Web Concepts · 100 Congress Ave, Suite 200, Austin, TX 78701
Reply "no thanks" if you prefer not to hear from me again.
```

### C. Dentists & Medical Clinics
```text
Subject: Emergency contact & appointment booking on [Clinic Name]'s site

Hi [Doctor/Team],

I was looking at your mobile website and noticed patients in urgent need have to scroll through multiple paragraphs of clinic history before reaching the emergency dispatch number.

I put together a quick side-by-side visual comparing your current mobile layout with a clean concept fix featuring 1-tap emergency calling and easy patient intake booking:

[ATTACHED INLINE IMAGE: mobile-comparison.jpg]

Would you like me to send over the working preview link?

Best regards,
John Puri · Studio Lead
Austin Web Concepts · 100 Congress Ave, Suite 200, Austin, TX 78701
Reply "no thanks" if you prefer not to hear from me again.
```

### D. Contractors & Trades (HVAC, Roofing, Plumbing, Auto Repair)
```text
Subject: Mobile emergency dispatch layout on [Business Name]'s site

Hi [Name/Team],

I was looking at your mobile site while checking local services in the Austin area. On my phone screen, your 24/7 emergency dispatch phone number requires scrolling past 3 screens of text before customers can click to call.

I put together a quick side-by-side visual comparing your current mobile setup on the left with a clean 1-tap dispatch concept on the right:

[ATTACHED INLINE IMAGE: mobile-comparison.jpg]

Would you like me to send over the working preview link?

Best regards,
John Puri · Studio Lead
Austin Web Concepts · 100 Congress Ave, Suite 200, Austin, TX 78701
Reply "no thanks" if you prefer not to hear from me again.
```

---

## 4. Python MIME Assembler (Inline CID Image, Zero Links)

```python
# mailer/sender.py

import os
import smtplib
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
from email.mime.image import MIMEImage

def send_screenshot_first_email(
    to_email: str,
    business_name: str,
    subject: str,
    body_text: str,
    comparison_img_path: str
):
    msg = MIMEMultipart("related")
    msg["Subject"] = subject
    msg["From"] = f'"John Puri" <john@{os.getenv("MAIL_DOMAIN")}>'
    msg["To"] = to_email

    # Plaintext fallback
    msg_alt = MIMEMultipart("alternative")
    msg.attach(msg_alt)
    
    plain_text = f"{body_text}\n\n[Comparison image attached]\n\nBest,\nJohn Puri"
    msg_alt.attach(MIMEText(plain_text, "plain"))

    # HTML body referencing CID
    html_body = f"""
    <div style="font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, sans-serif; font-size: 15px; color: #1e293b; line-height: 1.6;">
        <p>{body_text.replace(chr(10), '<br>')}</p>
        <div style="margin: 18px 0;">
            <img src="cid:mobile-comparison-crop" alt="Mobile comparison preview" style="max-width: 100%; border-radius: 8px; border: 1px solid #cbd5e1; display: block;" />
        </div>
        <p>Would you like me to send over the working preview link?</p>
        <p style="margin-top: 24px; color: #64748b; font-size: 12px;">
            Best regards,<br>
            <strong>John Puri</strong> &middot; Studio Lead<br>
            Austin Web Concepts &middot; 100 Congress Ave, Austin, TX 78701<br>
            <em>Reply "no thanks" if you prefer not to hear from me again.</em>
        </p>
    </div>
    """
    msg_alt.attach(MIMEText(html_body, "html"))

    # Attach the side-by-side JPEG as an inline CID part
    with open(comparison_img_path, "rb") as f:
        img_part = MIMEImage(f.read(), _subtype="jpeg")
        img_part.add_header("Content-ID", "<mobile-comparison-crop>")
        img_part.add_header("Content-Disposition", "inline", filename="mobile-comparison.jpg")
        msg.attach(img_part)

    # Dispatch via transactional SMTP (Postmark / SendGrid / SES)
    with smtplib.SMTP_SSL(os.getenv("SMTP_HOST"), 465) as server:
        server.login(os.getenv("SMTP_USER"), os.getenv("SMTP_PASS"))
        server.sendmail(msg["From"], [to_email], msg.as_string())
        
    print(f"✅ Dispatched screenshot-first email to: {to_email}")
```

---

## 5. Inbound Reply Triage Logic

When an owner replies:
1. **Opt-Out / "No Thanks" / "Stop":** Instantly insert domain into `global_suppression`. Never email them again.
2. **"Yes, send the link" / "Curious to see it":** OpenClaw pings your Slack/Discord. You click `[APPROVE]`. The system mints a 14-day signed link and replies **in the same email thread**:
   > *"Hi [Name], here is the working mobile concept we put together: [LINK]. It's hosted on our private studio domain and expires in 14 days. If you'd like to put a clean, high-speed mobile layout like this live for a flat $1,500 all-inclusive, let me know!"*
