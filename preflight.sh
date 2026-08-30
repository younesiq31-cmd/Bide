#!/usr/bin/env sh
set -eu
command -v docker >/dev/null || exit 1
test -f .env.production || { echo 'Create .env.production from .env.production.example'; exit 1; }
docker compose -f docker-compose.production.yml config >/dev/null
echo 'Preflight OK'
