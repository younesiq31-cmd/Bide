#!/usr/bin/env sh
set -eu
mkdir -p backups
stamp=$(date +%Y%m%d_%H%M%S)
docker compose -f docker-compose.production.yml exec -T postgres pg_dump -U autohub -d autohub | gzip > backups/autohub_${stamp}.sql.gz
echo backups/autohub_${stamp}.sql.gz
