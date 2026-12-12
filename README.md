# Linux System Monitoring & Troubleshooting Toolkit

A Bash-based Linux administration project for system health checks, service status checks, journal review, and timestamped reports. Suitable for Ubuntu and Ubuntu on WSL2.

## Features
- Hostname, kernel, uptime, CPU/load, memory and filesystem report
- Configurable disk usage warning threshold
- systemd service checks with clear missing-service handling
- Recent warning/error journal collection
- Timestamped reports
- Read-only diagnostics: no services stopped, files deleted, or settings changed

## Run locally
```bash
chmod +x scripts/*.sh
./scripts/health_report.sh
./scripts/service_check.sh cron
./scripts/log_report.sh
```

Set a different disk threshold:
```bash
DISK_WARN_THRESHOLD=70 ./scripts/health_report.sh
```

## Structure
- `scripts/` — Bash utilities
- `docs/` — architecture, testing and troubleshooting lab
- `reports/sample/` — illustrative sample report
- `site/` — static portfolio page for GitHub Pages

**Important:** Bash scripts run on your Linux/WSL2 machine. GitHub Pages hosts only the documentation/showcase page; it does not run scripts or monitor your computer remotely.

Review reports and redact hostnames, usernames, IP addresses and private log messages before publishing. See `docs/TROUBLESHOOTING.md` and `docs/TESTING.md`.
