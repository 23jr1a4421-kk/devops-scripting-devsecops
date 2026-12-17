#!/bin/bash
echo "===== System Health Check ====="
echo "Date & Time: $(date)"
echo "Current User: $(whoami)"
echo ""

DISK_USAGE=$(df -h / | awk 'NR==2 {print $(NF-1)}' | tr -d '%')
echo "Current Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt 80 ]; then
  echo "WARNING: Disk usage is above 80%! Please free up space."
else
  echo "OK: Disk usage is under control."
fi
echo "==============================="
