#!/bin/bash
set -euo pipefail

mkdir -p "$1"
chown root:"$2" "$1"
chmod 2750 "$1"

cat > /etc/logrotate.d/app <<CFG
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

chown root:root /etc/logrotate.d/app
chmod 0644 /etc/logrotate.d/app
