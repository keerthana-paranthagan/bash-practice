#!/bin/bash
# Script: 06_retry.sh
# Purpose: Retry pattern — used for pod startup checks, API health checks

MAX_RETRIES="${1:-5}"       # Default 5 retries
RETRY_DELAY="${2:-5}"       # Default 5 seconds delay
TARGET="${3:-google.com}"   # Default check google.com

echo "======================================"
echo " Retry Pattern Demo"
echo " Target: $TARGET"
echo " Max retries: $MAX_RETRIES"
echo " Delay between retries: ${RETRY_DELAY}s"
echo "======================================"
echo ""

attempt=1
success=false

while [ $attempt -le $MAX_RETRIES ]; do
    echo "[Attempt $attempt/$MAX_RETRIES] Checking $TARGET..."
    
    # Try to ping the target (1 packet, 3 second timeout)
    if ping -c 1 -W 3 "$TARGET" > /dev/null 2>&1; then
        echo "[SUCCESS] $TARGET is reachable!"
        success=true
        break
    fi
    
    echo "[FAILED] Could not reach $TARGET"
    
    # If not the last attempt, wait
    if [ $attempt -lt $MAX_RETRIES ]; then
        echo "[WAITING] Retrying in ${RETRY_DELAY}s..."
        sleep $RETRY_DELAY
    fi
    
    attempt=$((attempt + 1))
done

echo ""

if [ "$success" = true ]; then
    echo "Final result: SUCCESS after $((attempt)) attempt(s)"
    exit 0
else
    echo "Final result: FAILED after $MAX_RETRIES attempts"
    exit 1
fi