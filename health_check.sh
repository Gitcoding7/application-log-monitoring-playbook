#!/bin/bash
# Quick L1/L2 Application Health Check Script

LOG_FILE="sample_app.log"

echo "--- Recent Error & Critical Logs ---"
grep -iE "ERROR|CRITICAL|WARN" "$LOG_FILE"

echo ""
echo "--- Disk Space Usage ---"
df -h

echo ""
echo "--- Top Memory Consuming Processes ---"
ps aux --sort=-%mem | head -n 6
