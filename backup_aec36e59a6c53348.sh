#!/bin/bash

# Backup script - backs up a directory to a timestamped folder

# Check if source directory is provided
if [ $# -lt 1 ]; then
    echo "Usage: $0 <source_directory> [backup_destination]"
    echo "  source_directory: Directory to backup"
    echo "  backup_destination: Optional destination folder (default: ./backups)"
    exit 1
fi

SOURCE_DIR="$1"
BACKUP_DEST="${2:-./backups}"

# Validate source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Create backup destination if it doesn't exist
mkdir -p "$BACKUP_DEST"

# Generate timestamp for the backup folder
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FOLDER="$BACKUP_DEST/backup_$TIMESTAMP"

# Perform the backup
echo "Backing up '$SOURCE_DIR' to '$BACKUP_FOLDER'..."
cp -r "$SOURCE_DIR" "$BACKUP_FOLDER"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_FOLDER"
else
    echo "Error: Backup failed."
    exit 1
fi
