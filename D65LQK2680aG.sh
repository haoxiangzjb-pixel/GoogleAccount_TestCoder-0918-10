#!/bin/bash

# Function to create a backup of a directory with a timestamp
backup_directory() {
    local source_dir="$1"
    local dest_base="$2"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [destination_base_directory]"
        echo "Example: $0 /path/to/source /path/to/backups"
        exit 1
    fi
    
    # Set default destination if not provided
    if [ -z "$dest_base" ]; then
        dest_base="./backups"
    fi
    
    # Validate source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create destination directory if it doesn't exist
    mkdir -p "$dest_base"
    
    # Generate timestamp in YYYY-MM-DD_HH-MM-SS format
    timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
    
    # Create destination backup folder name
    backup_folder="${dest_base}/backup_$(basename "$source_dir")_${timestamp}"
    
    # Create the backup directory
    mkdir -p "$backup_folder"
    
    # Perform the backup using rsync for efficiency
    echo "Backing up '$source_dir' to '$backup_folder'..."
    rsync -av --exclude='.DS_Store' "$source_dir/" "$backup_folder/"
    
    if [ $? -eq 0 ]; then
        echo "Backup completed successfully!"
        echo "Backup location: $backup_folder"
    else
        echo "Error occurred during backup."
        exit 1
    fi
}

# Call the function with command line arguments
backup_directory "$1" "$2"