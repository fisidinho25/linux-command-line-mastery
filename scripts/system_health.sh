#!/usr/bin/env bash
set -euo pipefail
echo "=== System Health Snapshot ($(date -u '+%Y-%m-%d %H:%M:%S UTC')) ==="
echo "Hostname : $(hostname)"
echo "Uptime   : $(uptime -p)"
echo ""
echo "--- Disk Usage (Root Filesystem) ---"
df -h /
echo ""
free -h
echo ""
echo "--- Top 5 Processes by CPU ---"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
DISK_PCT="$(df -P / | awk 'NR==2 {gsub(/%/,""); print $5}')"
MEM_PCT="$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')"
DISK_LIMIT=80
MEM_LIMIT=85
STATUS=0

echo ""
echo "--- Threshold Checks ---"
if [ "$DISK_PCT" -ge "$DISK_LIMIT" ]; then
    echo "ALERT: Disk at ${DISK_PCT}% (>= ${DISK_LIMIT}%)"
    STATUS=1
fi

if [ "$MEM_PCT" -ge "$MEM_LIMIT" ]; then
    echo "ALERT: Memory at ${MEM_PCT}% (>= ${MEM_LIMIT}%)"
    STATUS=1
fi

if [ "$STATUS" -eq 0 ]; then
    echo "OK: Disk (${DISK_PCT}%) and Memory (${MEM_PCT}%) are within thresholds."
fi

exit "$STATUS"
