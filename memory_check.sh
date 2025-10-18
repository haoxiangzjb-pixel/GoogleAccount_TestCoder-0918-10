#!/bin/bash

# Script to check system memory usage and save to a randomly named file

# Get memory usage information
memory_info=$(free -h)

# Create a random filename in the workspace directory
random_name=$(mktemp --tmpdir=/workspace --suffix=.sh)

# Save memory information to the randomly named file
echo "# Memory usage information" > "$random_name"
echo "$(date): Memory usage report" >> "$random_name"
echo "" >> "$random_name"
echo "$memory_info" >> "$random_name"

echo "Memory usage information saved to: $random_name"
cat "$random_name"