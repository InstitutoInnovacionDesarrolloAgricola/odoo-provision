#!/usr/bin/env bash
set -euo pipefail
STAMP=$(date +%F_%H%M)
BACKUP_DIR=/var/backups/odoo
mkdir -p "$BACKUP_DIR"
PGPASSWORD='{{ db_password }}' pg_dump -h {{ pg_host }} -p {{ pg_port }} -U {{ db_role }} {{ db_name }} \
  | gzip > "$BACKUP_DIR/{{ db_name }}_${STAMP}.sql.gz"
tar -C /opt/odoo/.local/share/Odoo -czf "$BACKUP_DIR/{{ db_name }}_filestore_${STAMP}.tgz" "filestore/{{ db_name }}" || true
find "$BACKUP_DIR" -type f -mtime +7 -delete
