# 🧠 Multi-Model Routing: AgentRouter (`gpt-6.2-sol`) + OpenCode Go
**Verified Endpoints:**
- **AgentRouter (`gpt-6.2-sol`):** `https://agentrouter.org/v1` via **Codex CLI** (`wire_api = "responses"`)
- **OpenCode Go (`qwen3.7-plus`, `qwen3.8-flash`, `glm-5.3`, `kimi-k3.1-pro`):** `https://opencode.ai/zen/go/v1`

**Security Rule:** Store keys only in `~/.zshrc` or `services/orchestrator/.env`. Never hardcode secrets in tracked files.

---

## 1. Verified 5-Model Workforce Matrix (Live-Tested)

| Model ID | Provider | CLI / Endpoint | Studio Role |
|---|---|---|---|
| **`gpt-6.2-sol`** | **AgentRouter** | `codex exec -m gpt-6.2-sol` (`responses` API) | **Lead Strategist & Architect:** System topology, offer/pricing design, failure-mode reviews. |
| **`qwen3.8-flash`** | **OpenCode Go** | `https://opencode.ai/zen/go/v1` | **Fast Builder & Transform Engine:** `ConceptSpec` JSON, Astro templates, bulk worker scripts. |
| **`qwen3.7-plus`** | **OpenCode Go** | `https://opencode.ai/zen/go/v1` | **Copywriter & Triage Specialist:** Revenue-leak outreach emails, reply sentiment, objections. |
| **`glm-5.3`** | **OpenCode Go** | `https://opencode.ai/zen/go/v1` | **Systems & Security Architect:** Docker/SSRF isolation, SQL schemas, Playwright/Actor design. |
| **`kimi-k3.1-pro`** | **OpenCode Go** | `https://opencode.ai/zen/go/v1` | **Principal Code & QA Auditor:** Async concurrency bugs, HTML dump QA, selector regressions. |
| **Gemini 4 Hydrogen** | **Native Antigravity** | Native IDE | **Studio Coordinator & Visual QA:** Orchestrates agents, Mission Control UI, visual proof checks. |

> [!NOTE]
> **AgentRouter Client Compatibility:** During live testing (`2026-12-02`), **`codex exec -m gpt-6.2-sol`** using `wire_api = "responses"` on `https://agentrouter.org/v1` succeeded cleanly (`OK`), whereas `claude` CLI rejected `gpt-6.2-sol` locally (`unrecognized_model`) and timed out on Anthropic routes. Use **Codex CLI** for `gpt-6.2-sol` via AgentRouter, and **OpenCode Go** for `qwen3.8-flash`, `qwen3.7-plus`, `glm-5.3`, and `kimi-k3.1-pro`.

---

## 2. Codex CLI + AgentRouter Config (`~/.codex/config.toml`)

```toml
model = "gpt-6.2-sol"
model_provider = "AgentRouter"

[model_providers.AgentRouter]
name = "AgentRouter"
base_url = "https://agentrouter.org/v1"
env_key = "CODEX_GATEWAY_API_KEY"
wire_api = "responses"

[model_providers.AgentRouter.models]
"gpt-6.2-sol" = { name = "GPT-6.2 Sol" }
```

In `~/.zshrc`:
```bash
export CODEX_GATEWAY_API_KEY="sk-your_agentrouter_key_here"
export OPENCODE_BASE_URL="https://opencode.ai/zen/go/v1"
export OPENCODE_API_KEY="oc_sk_your_opencode_go_key_here"

# Optional token reduction proxy (60-90% CLI savings)
# brew install rtk && rtk init --global
```

---

## 3. OpenCode Go Streaming Client Pattern

Always pass `x-opencode-session` and `stream=True` with `max_tokens >= 4000` so reasoning models (`glm-5.3`, `kimi-k3.1-pro`) never time out or exhaust tokens on reasoning before emitting content:

```python
import json, os, urllib.request

def call_opencode_go(model: str, prompt: str, session_id: str = "studio-worker") -> str:
    req = urllib.request.Request(
        f"{os.getenv('OPENCODE_BASE_URL', 'https://opencode.ai/zen/go/v1')}/chat/completions",
        data=json.dumps({
            "model": model,
            "messages": [{"role": "user", "content": prompt}],
            "max_tokens": 4000,
            "temperature": 0.3,
            "stream": True,
        }).encode("utf-8"),
        headers={
            "Authorization": f"Bearer {os.environ['OPENCODE_API_KEY']}",
            "Content-Type": "application/json",
            "x-opencode-session": session_id,
            "User-Agent": "OpenCode/1.0",
        },
    )
    chunks = []
    with urllib.request.urlopen(req, timeout=90) as resp:
        for raw in resp:
            line = raw.decode("utf-8", errors="ignore").strip()
            if not line.startswith("data: ") or line == "data: [DONE]":
                continue
            delta = json.loads(line[6:])["choices"][0].get("delta", {})
            if delta.get("content"):
                chunks.append(delta["content"])
    return "".join(chunks)
```
