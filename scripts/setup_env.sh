#!/usr/bin/env bash
# Sets Ollama env based on hostname (24GB Mac Mini vs 48GB MBP).
# Source from ~/.zshrc: source /path/to/model-library/scripts/setup_env.sh

case "$(hostname -s)" in
  *[Mm]ini*)
    export OLLAMA_KV_CACHE_TYPE=q8_0
    export OLLAMA_FLASH_ATTENTION=1
    export OLLAMA_CONTEXT_LENGTH=16384
    export OLLAMA_KEEP_ALIVE=24h
    ;;
  *)
    export OLLAMA_KV_CACHE_TYPE=f16
    export OLLAMA_CONTEXT_LENGTH=65536
    export OLLAMA_KEEP_ALIVE=24h
    ;;
esac
