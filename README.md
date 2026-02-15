# model-library

A collection of Modelfiles (`.mf`) for Ollama on MBP & Mac Mini.

### Layout

- **Makefile** — Orchestrator: `make <target>` creates from Modelfile and runs.
- **scripts/setup_env.sh** — Sets `OLLAMA_KV_CACHE_TYPE` etc. by hostname. Source from `~/.zshrc`.
- **mac-mini/** — 24GB-optimized (hermes3-8b, qwen3-14b, qwen3-30b).
- **mbp/** — 48GB-optimized (qwen3-30b, deepseek-32b).

### Specs

**MBP:** M4 Pro, 48GB, 2TB  
**Mac Mini:** M4, 24GB, 512GB

### Setup

1. In `~/.zshrc`: `source /path/to/model-library/scripts/setup_env.sh`
2. Run a model: `make mac-mini-hermes3` or `make mbp-qwen3-30b` (etc.)

Mac Mini + cloudflared: https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/
