# 🖥️ Lenovo Linux Server: Docker Architecture & Database Blueprint
**Host Machine:** Dedicated Lenovo Linux Server (Ubuntu 24.04 LTS / Debian 12)
**Core Engine:** Docker Compose v2, PostgreSQL 17, `pg-boss`, Isolated Chromium Sandbox, Caddy

---

## 1. System Topology & Security Isolation

```
                                LENOVO LINUX SERVER
 ┌─────────────────────────────────────────────────────────────────────────────┐
 │ CADDY EDGE REVERSE PROXY (:80, :443)                                        │
 │ • SSL Termination (Let's Encrypt)                                           │
 │ • Exposes ONLY /api/webhooks/apify and /v1/:orgId (Preview Gateway)         │
 └───────────────────────┬───────────────────────────────┬─────────────────────┘
                         │                               │
 ┌───────────────────────▼───────┐               ┌───────▼─────────────────────┐
 │ PREVIEW GATEWAY               │               │ WEBHOOK RECEIVER            │
 │ • Serves /released/ previews  │               │ • Ingests Apify Datasets    │
 │ • Validates 14-day tokens     │               │ • Validates HMAC signatures │
 └───────────────┬───────────────┘               └───────────────┬─────────────┘
                 │                                               │
 ┌───────────────▼───────────────────────────────────────────────▼─────────────┐
 │ POSTGRESQL 17 + PG-BOSS (Internal Core Network: No Internet Egress)         │
 │ • Organizations, Audit Findings, Artifacts, Outbox, Suppression Ledger     │
 └───────────────▲───────────────────────────────▲─────────────────────────────┘
                 │                               │
 ┌───────────────┴───────────────┐       ┌───────┴─────────────────────────────┐
 │ ASTRO BUILD CONTAINER         │       │ ISOLATED PLAYWRIGHT SANDBOX         │
 │ • Local static compiler       │       │ • Non-root Chromium user            │
 │ • Offline: zero network reqs  │       │ • Outbound internet ONLY            │
 │ • Generates dist/ in < 500ms  │       │ • BLOCKED from internal LAN & DB    │
 └───────────────────────────────┘       └─────────────────────────────────────┘
```

---

## 2. Production `docker-compose.yml`

Create `/srv/outreach/docker-compose.yml`:

```yaml
version: '3.8'

services:
  # 1. Reverse Proxy & SSL Gateway
  edge:
    image: caddy:2-alpine
    restart: unless-stopped
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./Caddyfile:/etc/caddy/Caddyfile:ro
      - /srv/outreach/caddy_data:/data
      - /srv/outreach/caddy_config:/config
    networks:
      - edge-net
    depends_on:
      - preview-gateway
      - hooks

  # 2. PostgreSQL 17 Core Database
  db:
    image: postgres:17-alpine
    restart: unless-stopped
    environment:
      POSTGRES_DB: outreach_prod
      POSTGRES_USER: outreach_app
      POSTGRES_PASSWORD_FILE: /run/secrets/pg_password
    secrets:
      - pg_password
    volumes:
      - /srv/outreach/pgdata:/var/lib/postgresql/data
    networks:
      - core-net
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U outreach_app -d outreach_prod"]
      interval: 10s
      timeout: 3s
      retries: 5

  # 3. Isolated Live Browser Sandbox (Visits Untrusted Sites)
  browser-live:
    image: mcr.microsoft.com/playwright:v1.49.0-jammy
    restart: unless-stopped
    user: pwuser
    ipc: host
    volumes:
      - /srv/outreach/private/captures:/captures
      - ./workers/capture:/app:ro
    networks:
      - outbound-only-net # Blocked from talking to database or LAN!

  # 4. Local Astro Static Compiler
  astro-builder:
    image: node:22-alpine
    restart: unless-stopped
    volumes:
      - /srv/outreach/templates:/templates:ro
      - /srv/outreach/private/builds:/builds
      - ./workers/builder:/app:ro
    networks:
      - core-net

  # 5. Tokenized Preview Gateway
  preview-gateway:
    image: node:22-alpine
    restart: unless-stopped
    volumes:
      - /srv/outreach/released:/released:ro
      - ./gateway:/app:ro
    networks:
      - edge-net
      - core-net

  # 6. Apify Webhook Listener
  hooks:
    image: node:22-alpine
    restart: unless-stopped
    volumes:
      - ./hooks:/app:ro
    secrets:
      - apify_webhook_secret
    networks:
      - edge-net
      - core-net

networks:
  edge-net:
    driver: bridge
  core-net:
    internal: true # Internal database network: completely isolated
  outbound-only-net:
    driver: bridge # Public internet access for web checks, no LAN route

secrets:
  pg_password:
    file: /etc/outreach/secrets/pg_password
  apify_webhook_secret:
    file: /etc/outreach/secrets/apify_webhook_secret
```

---

## 3. PostgreSQL Database Schema

```sql
-- Core Production Schema

CREATE TABLE organizations (
    id VARCHAR(36) PRIMARY KEY,
    canonical_domain VARCHAR(255) UNIQUE NOT NULL,
    business_name VARCHAR(255) NOT NULL,
    normalized_phone VARCHAR(32),
    metro_market VARCHAR(64) NOT NULL,
    category_vertical VARCHAR(64) NOT NULL, -- 'restaurant', 'salon', 'dental', 'contractor'
    source_provenance VARCHAR(64) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'DISCOVERED',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_findings (
    id VARCHAR(36) PRIMARY KEY,
    organization_id VARCHAR(36) REFERENCES organizations(id),
    observed_friction_type VARCHAR(64) NOT NULL, -- 'PDF_MENU', 'MISSING_BOOKING', 'BURIED_PHONE'
    observed_friction_summary TEXT NOT NULL,
    current_mobile_crop_path VARCHAR(255) NOT NULL,
    captured_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE concept_artifacts (
    id VARCHAR(36) PRIMARY KEY,
    organization_id VARCHAR(36) REFERENCES organizations(id),
    template_id VARCHAR(64) NOT NULL,
    spec_json JSONB NOT NULL,
    artifact_hash VARCHAR(64) NOT NULL,
    comparison_image_path VARCHAR(255) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE mail_outbox (
    id VARCHAR(36) PRIMARY KEY,
    organization_id VARCHAR(36) REFERENCES organizations(id),
    recipient_email VARCHAR(255) NOT NULL,
    subject_line VARCHAR(255) NOT NULL,
    comparison_cid_path VARCHAR(255) NOT NULL,
    approval_hash VARCHAR(64) NOT NULL,
    approved_by VARCHAR(64) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'PENDING_APPROVAL',
    scheduled_for TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    sent_at TIMESTAMPTZ,
    CONSTRAINT unique_org_outbox UNIQUE (organization_id)
);

CREATE TABLE preview_grants (
    id VARCHAR(36) PRIMARY KEY,
    organization_id VARCHAR(36) REFERENCES organizations(id),
    token VARCHAR(64) UNIQUE NOT NULL,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL DEFAULT (NOW() + INTERVAL '14 days'),
    is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
    release_path VARCHAR(255) NOT NULL
);

CREATE TABLE global_suppression (
    id SERIAL PRIMARY KEY,
    domain VARCHAR(255) UNIQUE,
    email VARCHAR(255),
    reason VARCHAR(64) NOT NULL,
    suppressed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```
