#!/bin/bash
set -euo pipefail

LOG_DIR="${1:-/var/log/app}"
LOG_GROUP="${2:-www-data}"
LOGROTATE_CFG="/etc/logrotate.d/app"

mkdir -p "$1"
chown root:"$2" "$1"
chmod 2750 "$1"

cat > "$LOGROTATE_CFG" <<CFG
${1}/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    delaycompress
    sharedscripts
    create 0640 root ${2}
}
CFG

chown root:root "$LOGROTATE_CFG"
chmod 0644 "$LOGROTATE_CFG"
