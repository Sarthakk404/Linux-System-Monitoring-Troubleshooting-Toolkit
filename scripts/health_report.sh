#!/usr/bin/env bash
set -u
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
REPORT_DIR="${REPORT_DIR:-$PROJECT_DIR/reports}"
THRESHOLD="${DISK_WARN_THRESHOLD:-80}"

if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]] || (( THRESHOLD < 1 || THRESHOLD > 100 )); then
  echo "Error: DISK_WARN_THRESHOLD must be an integer from 1 to 100." >&2
  exit 2
fi

mkdir -p "$REPORT_DIR"
REPORT_FILE="$REPORT_DIR/health_report_$(date '+%Y%m%d_%H%M%S').txt"
{
  echo "LINUX SYSTEM HEALTH REPORT"
  echo "Generated: $(date)"
  echo "Hostname: $(hostname)"
  echo "Kernel: $(uname -sr)"
  echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
  echo
  echo "CPU AND LOAD"
  echo "Logical CPU cores: $(getconf _NPROCESSORS_ONLN 2>/dev/null || echo Unknown)"
  if [[ -r /proc/loadavg ]]; then
    read -r a b c _ < /proc/loadavg
    echo "Load average (1, 5, 15 min): $a, $b, $c"
  fi
  echo
  echo "MEMORY"
  command -v free >/dev/null 2>&1 && free -h || echo "free command not found"
  echo
  echo "FILESYSTEM USAGE"
  df -h -x tmpfs -x devtmpfs
  echo
  echo "FILESYSTEMS AT OR ABOVE ${THRESHOLD}% USED"
  df -P -x tmpfs -x devtmpfs | awk -v t="$THRESHOLD" 'NR==1 {print; next} {u=$5; gsub(/%/,"",u); if (u ~ /^[0-9]+$/ && u>=t) print}'
  echo
  echo "Report saved to: $REPORT_FILE"
  echo "Checks are read-only; no system settings were changed."
} | tee "$REPORT_FILE"
echo
echo "Saved report: $REPORT_FILE"
