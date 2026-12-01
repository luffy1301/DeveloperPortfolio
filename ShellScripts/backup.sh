
#!/bin/bash

# Author: Harsh Singh
# Purpose: Create a compressed backup of a specified folder

# Check if an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

# Check if the source folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source folder does not exist!"
    exit 1
fi

# Set backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

# Create backup directory
mkdir -p "$BACKUP_DIR" || exit 1

# Generate timestamps
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_TIME=$(date +"%Y-%m-%d %H:%M:%S")

# Set backup filename
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then

    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Filename: $BACKUP_FILE"
    echo "Size: $SIZE"

    echo "$LOG_TIME | SUCCESS | $BACKUP_FILE | $SIZE" >> "$BACKUP_DIR/backup.log"

else
    echo "Backup failed!"
    echo "$LOG_TIME | FAILED | $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
