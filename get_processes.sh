#!/bin/bash

# Script to get processes and save to a file with random name

# Get process list in a CSV-like format
echo "PID,PPID,USER,COMMAND" > temp_processes.txt
ps -eo pid,ppid,user,comm --no-headers | while read -r line; do
    echo "$line" >> temp_processes.txt
done

# Generate random filename
random_filename="processes_$(shuf -i 1000-9999 -n 1).csv"

# Move temp file to random filename
mv temp_processes.txt "$random_filename"

echo "Processes saved to $random_filename"