#!/bin/bash

#Author: Harsh Singh
# Purpose: Create a compressed backup

SOURCE="Linux"
DESTINATION="Backups"

#check source directory
if [ ! -d "$SOURCE" ];then
	echo "Source folder does not exist!"
	exit 1
fi

# Create backup directory
mkdir -p "$DESTINATION"

# Generate timestamp 
DATE=$(date +%Y%m%d_%H%M%S)

# Create compressed backup
if tar -czf "$DESTINATION/Linux_backup_$DATE.tar.gz" "$SOURCE"; then
	echo "Backup created successfully!"
	echo "Location: $DESTINATION/Linux_backup_$DATE.tar.gz"
else
	echo "Backup failed!"
	exit 1
fi

