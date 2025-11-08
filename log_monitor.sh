#!/bin/bash
# Log Monitoring Script - Day 3
LOG_FILE="/var/log/syslog"
ALERT_FILE="$HOME/log_alerts.txt"

if [ ! -r "$LOG_FILE" ]; then
  echo "⚠️ Cannot read $LOG_FILE. Try running with sudo."
  exit 1
fi

grep -iE "error|failed|warning" "$LOG_FILE" > "$ALERT_FILE"
COUNT=$(wc -l < "$ALERT_FILE" 2>/dev/null || echo 0)

if [ "$COUNT" -gt 0 ]; then
    echo "⚠️ Found $COUNT alerts. Check $ALERT_FILE for details."
else
    echo "✅ No critical log entries found."
fi
