# local/ — berkas khusus mesin ini

Bukan bagian upstream `jiwoochris/artex-global`. Jangan kirim ke PR upstream.

| Berkas | Untuk apa |
|---|---|
| `start-local.sh` | Jalur jalan lokal: LLM proxy host, DSN change-me-please, lalu `./artex server` |
| `init-user.sql` | Buat user Postgres host (`artex` / `change-me-please`) |
| `audit/2026-12-15.md` | Provenance build lokal. Sumber kebenaran larangan di bawah |
| `bin/` | Bundel Windows 0.3.15 (teks saja, tanpa .exe). Snapshot beku, jangan disunting |

`docker-compose.override.yml` sengaja tinggal di root karena compose hanya
memuatnya otomatis dari direktori project. `.env` juga tetap di root.

## Larangan
- `docker compose up` tanpa `--no-build`
- `docker compose pull`
- `docker image prune -a`
- `git add -A` sebelum commit normalisasi EOL
- Menyebut `:latest` atau `local-2026-12-15` sebagai acuan rilis GHCR

## Rollback
    ARTEX_TAG=prelocal-2026-10-13 docker compose up -d --no-build
