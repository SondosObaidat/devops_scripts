#!/bin/bash
sudo mkdir -p /var/log/health
{
    echo "HEALTH CHECK: $(date) ====="
    echo
    echo "Uptime"
    uptime
    echo
    echo "CPU Usage"
    top -bn1 | grep "Cpu(s)"
    echo
    echo "Memory Usage"
    free -h
    echo
    echo "Disk Usage"
    df -h
    echo
    echo "CHECK COMPLETE"
    echo
} >> /var/log/health/health-$(date +%F).log

