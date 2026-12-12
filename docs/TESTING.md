# Testing Checklist

Run from the repository root.

```bash
bash -n scripts/health_report.sh
bash -n scripts/service_check.sh
bash -n scripts/log_report.sh
./scripts/health_report.sh
DISK_WARN_THRESHOLD=70 ./scripts/health_report.sh
DISK_WARN_THRESHOLD=abc ./scripts/health_report.sh
./scripts/service_check.sh
./scripts/service_check.sh definitely-not-a-real-service
LOG_LINES=20 ./scripts/log_report.sh
LOG_LINES=900 ./scripts/log_report.sh
```

Expected: syntax checks pass; normal inputs run; invalid threshold, missing service argument and invalid log line count are rejected. Journal and service tests depend on your WSL2/systemd setup. Record your actual results.
