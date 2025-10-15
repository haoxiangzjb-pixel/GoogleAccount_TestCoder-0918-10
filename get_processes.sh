#!/bin/bash

# Bash script to get processes and save to a file with a random name

# Generate a random filename in the current directory
random_name=$(mktemp --suffix=.txt --tmpdir=/workspace)
filename=$(basename "$random_name")

# Get the list of processes
processes=$(ps aux)

# Write the processes to the file
echo "$processes" > "$random_name"

echo "Process list saved to $filename"