# Architecture

The user runs an individual script. Each script validates its inputs, reads Linux system information, prints findings, and (where relevant) writes a timestamped report.

```text
User -> Bash script -> validate environment/arguments
                    -> read system metrics / service state / journal
                    -> display findings
                    -> save report locally
```

The toolkit uses Bash and standard Linux utilities. `systemctl` and `journalctl` features depend on systemd and permissions. WSL2 supports the basic health report; service and journal functionality depends on the WSL systemd configuration.

This is a local diagnostic toolkit, not a continuous monitoring server, alerting platform, or remote fleet-management system.
