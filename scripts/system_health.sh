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
