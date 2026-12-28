#!/bin/bash
set -euo pipefail

AUDITOR_USER="${1:-auditor}"
WRAPPER="/usr/local/bin/audit-read-secret"
TARGET_FILE="/var/www/html/secret_config.php"
SUDOERS_FILE="/etc/sudoers.d/90-audit-gateway"

cat > "$WRAPPER" <<INNER
#!/bin/bash
exec /bin/cat "$TARGET_FILE"
INNER

chown root:root "$WRAPPER"
chmod 0755 "$WRAPPER"

cat > "$SUDOERS_FILE" <<SUDO
${AUDITOR_USER} ALL=(root) NOPASSWD: ${WRAPPER}
SUDO

chown root:root "$SUDOERS_FILE"
chmod 0440 "$SUDOERS_FILE"
visudo -cf "$SUDOERS_FILE"
