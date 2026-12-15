#!/bin/bash
export ARTEX_LLM_PROVIDER=openai
export ARTEX_LLM_BASE_URL=http://host.docker.internal:20128/v1
export ARTEX_LLM_MODEL=bb-harian
export OPENAI_API_KEY=sk-1d3fd1a73968cccc-sb0zty-575abfec
export ARTEX_PG_DSN=postgres://artex:change-me-please@localhost:5432/artex?sslmode=disable
sudo service postgresql start
./artex server
