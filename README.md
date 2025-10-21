# devops_scripts

This repository automates system maintenance tasks on a Linux server

## Scripts

###  Sys-Health.sh
- Collects system uptime, CPU, memory, and disk usage.
- Logs output to `/var/log/health/health-YYYY-MM-DD.log`.
- Runs every 30 minutes via cron.

###  backup_logs.sh
- Archives `/var/log/*.log` files older than 7 days.
- Deletes backups older than 30 days.
- Runs daily via cron.

###  check_service.sh
- Checks if `nginx` service is active.
- Restarts it if stopped.
- Logs events to `/var/log/service-heal.log`.
- Runs every 5 minutes via root cron.

###  setup.sh
- Automates installation of all above scripts.
- Clones this repo (if not exists), copies scripts to `/usr/local/bin`, sets permissions, and configures cron jobs.

