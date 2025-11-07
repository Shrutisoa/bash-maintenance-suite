#!/bin/bash
# Script to check and log errors from syslog (writes output to /scripts)

LOG_FILE="/var/log/syslog"
OUTPUT_FILE="/scripts/error_logs_$(date +%F).txt"

if [ -f "$LOG_FILE" ]; then
    grep -i "error" "$LOG_FILE" > "$OUTPUT_FILE" 2>/dev/null
else
    echo "Syslog not found on this system." > "$OUTPUT_FILE"
fi

if [ -s "$OUTPUT_FILE" ]; then
    echo "$(date): Errors found and logged in $OUTPUT_FILE" | tee -a /scripts/maintenance.log
else
    echo "$(date): No errors found or syslog missing." | tee -a /scripts/maintenance.log
fi
