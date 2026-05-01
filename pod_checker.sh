#!/bin/bash
# Script: 04_pod_checker.sh
# Purpose: Check if a Kubernetes pod exists and its status
# Real DevOps use: Run this before trying to exec into or delete a pod

POD_NAME="$1"           # First argument = pod name
NAMESPACE="${2:-default}"  # Second argument OR default to "default"
                           # ${var:-default} = use $2 if set, else "default"

# ---- INPUT VALIDATION ----
if [ -z "$POD_NAME" ]; then
    echo "ERROR: No pod name provided"
    echo "Usage: $0 <pod-name> [namespace]"
    echo "Example: $0 my-app-pod-xyz production"
    exit 1
fi

echo "Checking pod: $POD_NAME in namespace: $NAMESPACE"
echo ""

# ---- CHECK IF kubectl IS AVAILABLE ----
if ! command -v kubectl &>/dev/null; then
    echo "WARNING: kubectl not found. Simulating for practice..."
    
    # SIMULATION MODE (for practice without a real cluster)
    case "$POD_NAME" in
        running-pod)
            echo "[STATUS] Pod $POD_NAME: Running"
            echo "[HEALTH] All containers ready"
            exit 0
            ;;
        pending-pod)
            echo "[STATUS] Pod $POD_NAME: Pending"
            echo "[INFO] Pod is waiting to be scheduled"
            exit 2
            ;;
        crashed-pod)
            echo "[STATUS] Pod $POD_NAME: CrashLoopBackOff"
            echo "[ERROR] Container is crashing repeatedly"
            exit 3
            ;;
        *)
            echo "[STATUS] Pod $POD_NAME: Not Found"
            exit 1
            ;;
    esac
fi

# ---- REAL kubectl CHECK ----
# Check if pod exists
if ! kubectl get pod "$POD_NAME" -n "$NAMESPACE" &>/dev/null; then
    echo "[NOT FOUND] Pod '$POD_NAME' does not exist in namespace '$NAMESPACE'"
    exit 1
fi

echo "[FOUND] Pod exists!"

# Get pod status
pod_status=$(kubectl get pod "$POD_NAME" -n "$NAMESPACE" \
    -o jsonpath='{.status.phase}')

echo "[STATUS] $pod_status"

# Make decision based on status
case "$pod_status" in
    Running)
        echo "[HEALTHY] Pod is running normally"
        exit 0
        ;;
    Pending)
        echo "[WARNING] Pod is pending (waiting for resources or scheduling)"
        exit 2
        ;;
    Failed|CrashLoopBackOff)
        echo "[ERROR] Pod has failed — check logs with:"
        echo "  kubectl logs $POD_NAME -n $NAMESPACE"
        exit 3
        ;;
    *)
        echo "[UNKNOWN] Status: $pod_status"
        exit 4
        ;;
esac