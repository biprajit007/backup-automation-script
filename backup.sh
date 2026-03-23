#!/usr/bin/env bash
set -euo pipefail
CONFIG_FILE="${1:-./backup.env}"
source "$CONFIG_FILE"
STAMP=$(date +%F_%H%M%S)
mkdir -p "$BACKUP_DIR"
ARCHIVE="$BACKUP_DIR/backup_$STAMP.tar.gz"
if [[ "${DRY_RUN:-true}" == "true" ]]; then
  echo "DRY RUN: tar -czf $ARCHIVE ${INCLUDE_PATHS}"
else
  tar -czf "$ARCHIVE" ${INCLUDE_PATHS}
fi
if [[ -n "${REMOTE_TARGET:-}" ]]; then echo "Remote sync target configured: $REMOTE_TARGET"; fi
if [[ -n "${S3_ENDPOINT:-}" ]]; then echo "S3 endpoint configured: $S3_ENDPOINT"; fi
