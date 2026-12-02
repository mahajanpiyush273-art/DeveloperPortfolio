#!/bin/bash
# Author: Piyush Mahajan (Roll No: 2601730165)
# Script: backup.sh - Creates a compressed backup of a given folder.

if [ $# -lt 1 ] || [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="${1%/}"
if [ -z "$SOURCE_DIR" ]; then
    SOURCE_DIR="$1"
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder '$SOURCE_DIR' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILE}"
LOG_FILE="${BACKUP_DIR}/backup.log"

if tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    SIZE=$(du -h "$BACKUP_PATH" | awk '{print $1}')
    echo "Backup created: ${BACKUP_FILE} (Size: ${SIZE})"
    echo "Saved at: ${BACKUP_PATH}"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: ${SOURCE_DIR} -> ${BACKUP_FILE} (${SIZE})" >> "$LOG_FILE"
else
    echo "Error: Backup failed for '$SOURCE_DIR'."
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: ${SOURCE_DIR}" >> "$LOG_FILE"
    exit 1
fi
