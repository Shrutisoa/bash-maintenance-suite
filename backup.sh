#!/bin/bash
# Script to create a system backup (stored inside container /scripts)

BACKUP_FILE="/scripts/backup_$(date +%F_%H-%M-%S).tar.gz"
tar -czf "$BACKUP_FILE" /home 2>/dev/null

if [ $? -eq 0 ]; then
    echo "$(date): Backup completed successfully -> $BACKUP_FILE" | tee -a /scripts/maintenance.log
else
    echo "$(date): Backup failed!" | tee -a /scripts/maintenance.log
fi
