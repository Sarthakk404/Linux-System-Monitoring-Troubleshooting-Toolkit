# Troubleshooting Lab

For each case, record symptom, environment, commands, observed output, verified root cause, resolution (only if performed), and prevention.

## 1. Service unit not found
Investigate with `systemctl list-unit-files --type=service`. The service may not be installed or may have a different unit name.

## 2. Installed service is inactive
Investigate with `systemctl status SERVICE --no-pager` and `journalctl -u SERVICE -n 50 --no-pager`. Do not restart it unless you understand the impact.

## 3. High disk usage
Use `df -h` to identify the affected mount point. Investigate a relevant directory with `du -sh DIRECTORY`. Do not delete files as a first response.

## 4. Journal access denied
Try `journalctl -p warning -n 20 --no-pager`. On your own machine, use sudo only if appropriate. WSL journal access depends on systemd configuration.

## 5. DNS resolution issue
Compare `getent hosts example.com` with `nslookup example.com` if installed. Inspect `/etc/resolv.conf`. Record evidence before concluding DNS is the cause.
