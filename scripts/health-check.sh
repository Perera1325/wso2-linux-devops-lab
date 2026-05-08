#!/bin/bash

# ==============================================================================
# Script: health-check.sh
# Description: Pings the WSO2 Micro Integrator Management API health check 
#              endpoint and exits with a non-zero code if unhealthy.
# ==============================================================================

WSO2_HOST="localhost"
WSO2_PORT="9164"
ENDPOINT="http://${WSO2_HOST}:${WSO2_PORT}/management/"
TIMEOUT=5

echo "[INFO] Performing health check on WSO2 MI..."
echo "[INFO] Endpoint: $ENDPOINT"

# Use curl to get the HTTP status code
HTTP_STATUS=$(curl -o /dev/null -s -w "%{http_code}\n" --max-time $TIMEOUT "$ENDPOINT")

if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "[SUCCESS] WSO2 MI is HEALTHY (HTTP $HTTP_STATUS)"
    exit 0
else
    echo "[ERROR] WSO2 MI is UNHEALTHY or UNREACHABLE (HTTP $HTTP_STATUS)"
    echo "[HINT] Run './restart-wso2.sh' or check the logs using 'docker logs wso2mi'"
    exit 1
fi
