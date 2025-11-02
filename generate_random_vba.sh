#!/bin/bash

# Generate a random filename with .vba extension
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 12 | head -n 1).vba

# Copy the macro to the randomly named file
cp /workspace/format_excel_macro.vba /workspace/"$random_name"

echo "VBA macro saved to: $random_name"
ls -la /workspace/*.vba