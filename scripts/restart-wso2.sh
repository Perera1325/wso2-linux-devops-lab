#!/bin/bash

# ==============================================================================
# Script: restart-wso2.sh
# Description: Safely restarts the WSO2 Micro Integrator Docker container.
#              This simulates a typical SRE task of bouncing a service.
# ==============================================================================

CONTAINER_NAME="wso2mi"
COMPOSE_DIR="../docker"

# Ensure we are running from the correct directory (or handle paths appropriately)
if [ ! -d "$COMPOSE_DIR" ]; then
    echo "[ERROR] Could not find docker directory. Please run this script from the 'scripts/' directory."
    exit 1
fi

echo "[INFO] Attempting to restart WSO2 MI container: $CONTAINER_NAME"

# Navigate to docker compose directory
cd "$COMPOSE_DIR" || exit

# Stop the container
echo "[INFO] Stopping container..."
docker compose stop "$CONTAINER_NAME"

# Wait for a moment
sleep 2

# Start the container
echo "[INFO] Starting container..."
docker compose start "$CONTAINER_NAME"

# Verify container is running
STATUS=$(docker inspect -f '{{.State.Status}}' "$CONTAINER_NAME" 2>/dev/null)

if [ "$STATUS" == "running" ]; then
    echo "[SUCCESS] WSO2 MI has been restarted successfully."
else
    echo "[ERROR] WSO2 MI failed to start. Current status: $STATUS"
    echo "[INFO] Fetching last 10 log lines for troubleshooting:"
    docker logs --tail 10 "$CONTAINER_NAME"
    exit 1
fi
