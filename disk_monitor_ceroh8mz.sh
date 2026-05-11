#!/bin/bash

# Disk usage monitor - alerts if usage exceeds 80%

THRESHOLD=80

# Get disk usage percentage for root filesystem (remove % sign)
USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}%, which exceeds the ${THRESHOLD}% threshold!"
    exit 1
else
    echo "OK: Disk usage is at ${USAGE}%"
    exit 0
fi
