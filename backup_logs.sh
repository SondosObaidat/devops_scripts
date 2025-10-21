#!/bin/bash
backup_dir="/var/backups/logs/$(date +%Y%m%d)"
sudo mkdir -p "$backup_dir"


find /var/log -type f -name "*.log" -mtime +7 -exec mv {} "$backup_dir"/ \;


find /var/backups/logs -mtime +30 -exec rm -rf {} \;

echo "Archive logs completed: $(date)"

