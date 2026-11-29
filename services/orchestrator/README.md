# 🎛️ Concept Studio Orchestrator & Topology
> **Central Coordinator** of the Autonomous Website Redesign & Concept Studio.

## 🎯 Role & Microservice Topology
The Orchestrator manages the lifecycle, queues, network bridges, and persistent state across all 4 microservices on the Lenovo Linux Server:

```
                                  ORCHESTRATOR HUB
 ┌────────────────────────────────────────────────────────────────────────────────┐
 │ CADDY EDGE PROXY (:80, :443)                                                   │
 └─────────────────────────┬──────────────────────────────┬───────────────────────┘
                           │                              │
 ┌─────────────────────────▼────────┐             ┌───────▼───────────────────────┐
 │ MICROSERVICE 04: OUTREACH        │             │ MICROSERVICE 01: SCOUT        │
 │ • Tokenized 14-day gateway       │             │ • Ingests Apify Google Maps   │
 │ • Inline CID Screenshot Mailer   │             │ • $85 Budget circuit breaker  │
 └─────────────────┬────────────────┘             └───────────────┬───────────────┘
                   │                                              │
 ┌─────────────────▼──────────────────────────────────────────────▼───────────────┐
 │ POSTGRESQL 17 + PG-BOSS (Internal Core Network: No Internet Egress)            │
 └─────────────────▲──────────────────────────────▲───────────────────────────────┘
                   │                              │
 ┌─────────────────┴────────────────┐     ┌───────┴───────────────────────────────┐
 │ MICROSERVICE 03: BUILDER         │     │ MICROSERVICE 02: CAPTURE              │
 │ • Astro SSG compilation          │     │ • Playwright Chromium sandbox         │
 │ • OpenCode Go DeepSeek V4.1 spec │     │ • Detects PDF menus & mobile flaws    │
 └──────────────────────────────────┘     └───────────────────────────────────────┘
```

## 🛠️ Microservice Directory
- **`scout-service/`** — [github.com/johnpuri/studio-scout-service](https://github.com/johnpuri/studio-scout-service)
- **`capture-service/`** — [github.com/johnpuri/studio-capture-service](https://github.com/johnpuri/studio-capture-service)
- **`builder-service/`** — [github.com/johnpuri/studio-builder-service](https://github.com/johnpuri/studio-builder-service)
- **`outreach-service/`** — [github.com/johnpuri/studio-outreach-service](https://github.com/johnpuri/studio-outreach-service)
- **`autonomous-redesign-studio`** (Master Monorepo Hub) — [github.com/johnpuri/autonomous-redesign-studio](https://github.com/johnpuri/autonomous-redesign-studio)
