#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/lib/common.sh"

DISK_LIMIT=80
MEM_LIMIT=85
STATUS=0

print_section "System Health Snapshot ($(date -u '+%Y-%m-%d %H:%M:%S UTC'))"
echo "Hostname : $(hostname)"
echo "Uptime   : $(uptime -p)"

print_section "Disk Usage (Root Filesystem)"
df -h /

print_section "Memory Usage"
free -h

print_section "Top 5 Processes by CPU"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

DISK_PCT="$(df -P / | awk 'NR==2 {gsub(/%/,""); print $5}')"
MEM_PCT="$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')"

print_section "Threshold Checks"
check_threshold "Disk" "$DISK_PCT" "$DISK_LIMIT" || STATUS=1
check_threshold "Memory" "$MEM_PCT" "$MEM_LIMIT" || STATUS=1

exit "$STATUS"
