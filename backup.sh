#!/bin/bash
# Backup Script - Day 1
BACKUP_SRC="$HOME/Documents"
BACKUP_DEST="$HOME/Backups"
DATE=$(date +%F_%H-%M-%S)
mkdir -p "$BACKUP_DEST"
tar -czf "$BACKUP_DEST/backup_$DATE.tar.gz" "$BACKUP_SRC" 2>/dev/null
if [ $? -eq 0 ]; then
    echo "✅ Backup completed successfully at $BACKUP_DEST/backup_$DATE.tar.gz"
else
    echo "❌ Backup failed! Check permissions or paths."
fi
