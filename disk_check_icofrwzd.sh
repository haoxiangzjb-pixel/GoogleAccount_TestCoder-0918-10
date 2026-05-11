#!/bin/bash

# Disk usage checker - alerts if over 80%

THRESHOLD=80

# Get disk usage percentage for root partition (remove % sign)
USAGE=$(df / | tail -1 | awk '{print $5}' | tr -d '%')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}%, which exceeds the ${THRESHOLD}% threshold!"
    exit 1
else
    echo "OK: Disk usage is at ${USAGE}%"
    exit 0
fi
