#!/bin/bash

# Script to check system memory usage and save to a random named file

# Get memory usage information
memory_info=$(free -h)

# Generate a random filename
random_name="memory_check_$(date +%s)_$((RANDOM)).txt"

# Save memory information to the randomly named file
echo "$memory_info" > "$random_name"

echo "Memory usage information saved to: $random_name"
echo "$memory_info"