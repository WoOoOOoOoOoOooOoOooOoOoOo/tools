# api-hub
A categorized Termux CLI catalog and live runner for **hundreds of free, no-sign-up, no-API-key public APIs and AI endpoints**.

## Structure
- `bin/api-hub.sh` — Main CLI (`api-hub`)
- `lib/api_core.sh` — Search, category filtering, HTTP execution, and directory sync functions
- `data/` — Categorized API catalogs (`ai`, `dev`, `network`, `finance`, `science`, `media`, `utility`, `fun`)
- `config/api-hub.conf` — Timeout, User-Agent, and cache directory settings
- `examples/demo.sh` — Runnable API and free AI examples
