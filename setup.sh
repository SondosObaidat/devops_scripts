#!/bin/bash

REPO_URL="git@github.com:SondosObaidat/devops_scripts.git"
TARGET_DIR="/home/sondos/devops-scripts"

echo "=== DevOps Setup Starting ==="


if [ ! -d "$TARGET_DIR" ]; then
    echo "Cloning repository..."
    git clone "$REPO_URL" "$TARGET_DIR"
else
    echo "Repository already exists, pulling latest changes..."
    cd "$TARGET_DIR" && git pull
fi

cd "$TARGET_DIR"


chmod +x Sys-Health.sh backup_logs.sh check_service.sh


sudo cp Sys-Health.sh /usr/local/bin/Sys-Health.sh
sudo cp backup_logs.sh /usr/local/bin/backup_logs.sh
sudo cp check_service.sh /usr/local/bin/check_service.sh


sudo mkdir -p /var/log/health
sudo mkdir -p /var/backups/logs


(sudo crontab -l 2>/dev/null; echo "*/30 * * * * /usr/local/bin/Sys-Health.sh") | crontab -
(sudo crontab -l 2>/dev/null; echo "0 0 * * * /usr/local/bin/backup_logs.sh") | crontab -
(sudo crontab -l 2>/dev/null; echo "*/5 * * * * /usr/local/bin/check_service.sh") | sudo crontab -

echo "Setup complete. All scripts installed and cron jobs configured."
echo "=== DevOps Setup Finished ==="

