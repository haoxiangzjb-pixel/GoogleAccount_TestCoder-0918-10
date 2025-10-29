#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to check memory usage
check_memory() {
    echo "Memory Usage Information:"
    echo "========================="
    free -h
    echo ""
    echo "Detailed Memory Information:"
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
    echo ""
    echo "Swap Information:"
    swapon --show
}

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Save memory information to the randomly named file
check_memory > "$random_filename"

echo "Memory usage information has been saved to: $random_filename"

# Display the content of the file
echo ""
echo "Content of $random_filename:"
echo "============================"
cat "$random_filename"