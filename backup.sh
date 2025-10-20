#!/bin/bash

# Automated backup for 01 october 2025


# Hard-coded date for demonstration
DATE="29-09-2025"


# Destination folder for the backup
DEST="$HOME/backups/mydata-$DATE"


# Create the destination folder (including parent dirs if missing)
mkdir -p "$DEST"


# Copy all files from ~/mydata to the dated backup folder
cp -r "$HOME/mydata/"* "$DEST" 2>>"$HOME/backups/backup.log" && \
    echo "$(date): Backup successful to $DEST" >> "$HOME/backups/backup.log" || \
    echo "$(date): Backup FAILED" >> "$HOME/backups/backup.log"


