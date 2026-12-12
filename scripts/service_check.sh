#!/usr/bin/env bash
set -u
if (( $# != 1 )); then
  echo "Usage: $0 <service-name> (example: $0 cron)" >&2
  exit 2
fi
SERVICE="$1"
if ! command -v systemctl >/dev/null 2>&1; then
  echo "ERROR: systemctl is unavailable. WSL may not have systemd enabled."
  exit 1
fi
if ! systemctl list-unit-files --type=service --no-legend 2>/dev/null | awk '{print $1}' | grep -Fxq "${SERVICE}.service"; then
  echo "Service: $SERVICE"
  echo "Result: NOT INSTALLED / UNIT NOT FOUND"
  echo "Check names with: systemctl list-unit-files --type=service"
  exit 3
fi
ACTIVE="$(systemctl is-active "$SERVICE" 2>/dev/null || true)"
ENABLED="$(systemctl is-enabled "$SERVICE" 2>/dev/null || true)"
echo "Service: $SERVICE"
echo "Active state: ${ACTIVE:-unknown}"
echo "Boot state: ${ENABLED:-unknown}"
if [[ "$ACTIVE" == "active" ]]; then
  echo "Result: HEALTHY"
else
  echo "Result: ATTENTION REQUIRED"
  systemctl status "$SERVICE" --no-pager -n 10 2>&1 | sed -n '1,18p'
  exit 1
fi
