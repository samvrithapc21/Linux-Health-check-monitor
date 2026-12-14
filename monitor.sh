#!/bin/bash

echo "=========================================="
echo "      LINUX SYSTEM HEALTH REPORT"
echo "=========================================="
echo "Hostname : $(hostname)"
echo "Date     : $(date)"
echo "Uptime   : $(uptime -p)"
echo ""

echo "--- CPU Load ---"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Usage: " 100 - $8 "%"}'
echo ""

echo "--- Memory Usage ---"
free -h | awk 'NR==2{printf "Used: %s / Total: %s (%.2f%%)\n", $3, $2, $3*100/$2 }'
echo ""

echo "--- Disk Usage (Root Partition) ---"
df -h / | awk 'NR==2{printf "Used: %s / Total: %s (%s)\n", $3, $2, $5}'
echo ""

echo "--- Top 5 Memory-Consuming Processes ---"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6
echo "=========================================="
