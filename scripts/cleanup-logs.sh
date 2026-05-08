#!/bin/bash

# ==============================================================================
# Script: cleanup-logs.sh
# Description: Scans a given directory for log files older than N days and 
#              removes them to prevent the disk from filling up.
# Usage: ./cleanup-logs.sh <log_directory> <days_to_keep>
# ==============================================================================

LOG_DIR=${1:-"../logs"}
DAYS_TO_KEEP=${2:-7}

echo "[INFO] Starting log cleanup process..."

if [ ! -d "$LOG_DIR" ]; then
    echo "[ERROR] Log directory '$LOG_DIR' does not exist."
    exit 1
fi

echo "[INFO] Finding '.log' files in '$LOG_DIR' older than $DAYS_TO_KEEP days..."

# Find and delete
# We use -name "*.log" to ensure we only target log files
# -mtime +N finds files modified more than N days ago
# 2>/dev/null hides permission denied errors

DELETED_COUNT=0

for file in $(find "$LOG_DIR" -type f -name "*.log" -mtime +"$DAYS_TO_KEEP" 2>/dev/null); do
    echo "Deleting: $file"
    rm -f "$file"
    DELETED_COUNT=$((DELETED_COUNT + 1))
done

if [ "$DELETED_COUNT" -eq 0 ]; then
    echo "[INFO] No old logs found to delete."
else
    echo "[SUCCESS] Deleted $DELETED_COUNT old log file(s)."
fi
