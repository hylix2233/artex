#!/bin/bash
export ARTEX_LLM_PROVIDER=openai
export ARTEX_LLM_BASE_URL=http://host.docker.internal:20128/v1
export ARTEX_LLM_MODEL=bb-harian
[ -f "$(dirname "$0")/.env" ] && { set -a; . "$(dirname "$0")/.env"; set +a; }
export ARTEX_PG_DSN=postgres://artex:change-me-please@localhost:5432/artex?sslmode=disable
sudo service postgresql start
./artex server
