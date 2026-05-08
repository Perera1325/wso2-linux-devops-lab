#!/bin/bash

# ==============================================================================
# Script: monitor-memory.sh
# Description: Checks system and container memory usage. Logs a warning if usage 
#              exceeds a specific threshold. Can be run via a cron job.
# ==============================================================================

THRESHOLD=85 # Alert threshold percentage
LOG_FILE="../logs/memory-monitor.log"
CONTAINER_NAME="wso2mi"

# Create logs directory if it doesn't exist
mkdir -p "../logs"

# Calculate total system memory usage percentage
# awk logic: (used / total) * 100
MEM_USAGE=$(free | grep Mem | awk '{printf("%.0f"), $3/$2 * 100.0}')

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "[$TIMESTAMP] Current System Memory Usage: $MEM_USAGE%" | tee -a "$LOG_FILE"

if [ "$MEM_USAGE" -ge "$THRESHOLD" ]; then
    echo "[WARNING] System memory usage ($MEM_USAGE%) exceeded threshold ($THRESHOLD%)!" | tee -a "$LOG_FILE"
    
    # Check if Docker container is running and get its memory usage
    if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
        CONT_MEM=$(docker stats --no-stream --format "{{.MemUsage}}" "$CONTAINER_NAME")
        echo "[INFO] Container '$CONTAINER_NAME' is currently using: $CONT_MEM" | tee -a "$LOG_FILE"
        echo "[ACTION REQUIRED] Consider investigating Java Heap memory or restarting the service." | tee -a "$LOG_FILE"
    else
        echo "[INFO] Container '$CONTAINER_NAME' is not running." | tee -a "$LOG_FILE"
    fi
else
    echo "[INFO] System memory is within normal limits." | tee -a "$LOG_FILE"
fi
