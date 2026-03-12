#!/bin/bash

SITE_DIR="$HOME/homelab-dashboard/site"
STATUS_FILE="$SITE_DIR/status.json"

HOSTNAME_VAL=$(hostname)
UPTIME_VAL=$(uptime -p | sed 's/^up //')
LOAD_VAL=$(cut -d ' ' -f1-3  /proc/loadavg)
MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}' )
MEM_USED=$(free -m | awk '/Mem:/ {print $3}')
DISK_USED=$(df -h / | awk 'NR==2 {print $3}')
DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}')
DISK_PCT=$(df -h / | awk 'NR==2 {print $5}')
KERNEL_VAL=$(uname -r)

if podman ps --format "{{.Names}}" | grep -q "^homelab-dashboard$"; then
  DASHBOARD_STATUS="running"
else
  DASHBOARD_STATUS="stopped"
fi

cat > "$STATUS_FILE" <<EOF
{
  "hostname": "$HOSTNAME_VAL",
  "uptime": "$UPTIME_VAL",
  "load": "$LOAD_VAL",
  "memory_used_mb": "$MEM_USED",
  "memory_total_mb": "$MEM_TOTAL",
  "disk_used": "$DISK_USED",
  "disk_total": "$DISK_TOTAL",
  "disk_percent": "$DISK_PCT",
  "kernel": "$KERNEL_VAL",
  "dashboard_container": "$DASHBOARD_STATUS"
}
EOF
