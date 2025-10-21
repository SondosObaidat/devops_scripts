#!/bin/bash
if ! systemctl is-active nginx; then
    systemctl restart nginx
    echo "$(date '+%Y-%m-%d %H:%M:%S') - nginx was not running and has been restarted." >> /var/log/service-heal.log
fi

