#!/bin/bash

# Check if source directory is provided as argument
if [ -z "$1" ]; then
    echo "Usage: $0 <source_directory> [destination_directory]"
    echo "If destination_directory is not provided, backup will be created in current directory"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-.}"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Create timestamped backup directory
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="$DEST_DIR/backup_$TIMESTAMP"

# Create the backup directory
mkdir -p "$BACKUP_DIR"

# Perform the backup using rsync for efficiency
echo "Backing up '$SOURCE_DIR' to '$BACKUP_DIR'..."
rsync -av --exclude='backup_*' "$SOURCE_DIR/" "$BACKUP_DIR/"

echo "Backup completed successfully in: $BACKUP_DIR"