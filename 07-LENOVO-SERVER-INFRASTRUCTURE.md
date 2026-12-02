# 🖥️ Infrastructure Blueprint: Lenovo Server Docker & Local Dev Mode
**Orchestrator Files:** [`docker-compose.yml`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/orchestrator/docker-compose.yml) · [`init.sql`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/orchestrator/init.sql) · [`.env.example`](file:///Users/johnpuri33/Desktop/John%20Docs/General/Business-Idea/services/orchestrator/.env.example)

---

## 1. Network Segmentation (SSRF-Hardened)

```
edge-net          ──▶ Caddy (:80/:443), outreach-service (:3000), scout-service (:8000)
core-net          ──▶ PostgreSQL 17 (:5432), scout-service, builder-service, outreach-service  [internal: true]
capture-net       ──▶ scout-service, builder-service ──▶ capture-service (:4010)              [internal: true]
outbound-only-net ──▶ capture-service ONLY (visits untrusted external sites; zero DB access)
```

---

## 2. Quickstart: Local Dev Mode (Zero Docker Required for Dashboard)

1. Copy environment template:
   ```bash
   cp services/orchestrator/.env.example services/orchestrator/.env
   ```
2. Boot `outreach-service` standalone (automatically uses fallback demo data if `DATABASE_URL` is unset):
   ```bash
   cd services/outreach-service && npm install && npm start
   # Open http://localhost:3000/dashboard
   ```

---

## 3. Production Startup on Lenovo Linux Server

1. Create host storage & secret files:
   ```bash
   sudo mkdir -p /srv/outreach/{pgdata,caddy_data,caddy_config,templates,released}
   sudo mkdir -p /srv/outreach/private/{captures,comparisons,builds}
   sudo mkdir -p /etc/outreach/secrets
   openssl rand -hex 24 | sudo tee /etc/outreach/secrets/pg_password >/dev/null
   openssl rand -hex 24 | sudo tee /etc/outreach/secrets/apify_webhook_secret >/dev/null
   echo "your_apify_token" | sudo tee /etc/outreach/secrets/apify_token >/dev/null
   echo "your_smtp_pass"  | sudo tee /etc/outreach/secrets/smtp_password >/dev/null
   sudo chmod 600 /etc/outreach/secrets/*
   ```
2. Launch all containers (auto-runs `init.sql` on first Postgres boot):
   ```bash
   cd services/orchestrator
   docker compose up -d --build
   docker compose ps
   ```
3. Verify health endpoints:
   ```bash
   curl -s http://localhost:8000/health   # scout-service
   curl -s http://localhost:3000/health   # outreach-service
   ```
