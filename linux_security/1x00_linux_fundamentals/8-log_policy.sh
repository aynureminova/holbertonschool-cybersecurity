#!/bin/bash
set -euo pipefail

LOG_DIR="${1:-/var/log/app}"
LOG_GROUP="${2:-www-data}"
LOGROTATE_CFG="/etc/logrotate.d/app"

mkdir -p "$LOG_DIR"
chown root:"$LOG_GROUP" "$LOG_DIR"
chmod 2750 "$LOG_DIR"

cat > "$LOGROTATE_CFG" <<CFG
${LOG_DIR}/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    delaycompress
    sharedscripts
    create 0640 root ${LOG_GROUP}
}
CFG

chown root:root "$LOGROTATE_CFG"
chmod 0644 "$LOGROTATE_CFG"
