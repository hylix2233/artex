#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

export ARTEX_LLM_PROVIDER=openai
export ARTEX_LLM_BASE_URL=http://host.docker.internal:20128/v1
export ARTEX_LLM_MODEL=bb-harian

if [ -f "$ROOT/.env" ]; then set -a; . "$ROOT/.env"; set +a; fi

export ARTEX_PG_DSN="postgres://artex:change-me-please@localhost:5432/artex?sslmode=disable"
sudo service postgresql start
exec ./artex server
