#!/bin/bash
# Author: YOUR NAME (Roll No: YOUR_ROLL_NO)
# Description: Creates a timestamped .tar.gz backup of a folder.

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

# 1. Argument check
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. Folder existence check
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

# 3. Create backup
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
FILE="backup_${TIMESTAMP}.tar.gz"

if tar -czf "$BACKUP_DIR/$FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")" 2>/dev/null; then
    SIZE=$(du -h "$BACKUP_DIR/$FILE" | cut -f1)
    echo "Backup successful: $FILE (Size: $SIZE)"
    echo "$(date '+%Y-%m-%d %H:%M:%S') SUCCESS $FILE $SIZE" >> "$LOG_FILE"
else
    echo "Backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') FAILED $SOURCE" >> "$LOG_FILE"
    exit 1
fi
