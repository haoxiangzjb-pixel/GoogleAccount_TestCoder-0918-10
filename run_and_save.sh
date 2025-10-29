#!/bin/bash

# Generate a random filename
random_name=$(openssl rand -hex 8).txt

# Run the F# script and save output to the randomly named file
echo "Running F# program and saving output to: $random_name"
dotnet fsi number_processor.fsx > "$random_name"

echo "Output saved to: $random_name"