#!/usr/bin/env bash
set -u
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
REPORT_DIR="${REPORT_DIR:-$PROJECT_DIR/reports}"
LINES="${LOG_LINES:-50}"
if ! [[ "$LINES" =~ ^[0-9]+$ ]] || (( LINES < 1 || LINES > 500 )); then
  echo "Error: LOG_LINES must be an integer from 1 to 500." >&2
  exit 2
fi
if ! command -v journalctl >/dev/null 2>&1; then
  echo "ERROR: journalctl is unavailable in this environment."
  exit 1
fi
mkdir -p "$REPORT_DIR"
REPORT_FILE="$REPORT_DIR/journal_report_$(date '+%Y%m%d_%H%M%S').txt"
echo "Collecting up to $LINES recent warning/error journal entries..."
if journalctl -p warning -n "$LINES" --no-pager > "$REPORT_FILE" 2>&1; then
  cat "$REPORT_FILE"
  echo
  echo "Saved log report: $REPORT_FILE"
  echo "Review for private information before sharing."
else
  echo "Journal access failed. On your own machine, retry with sudo if appropriate."
  rm -f "$REPORT_FILE"
  exit 1
fi
