#!/bin/bash
# Script: 08_pod_restart_proper.sh
# Purpose: Properly restart a crashed pod with all best practices

set -euo pipefail

# ====== CONFIGURATION ======
readonly SCRIPT_NAME=$(basename "$0")
readonly LOG_FILE="/tmp/${SCRIPT_NAME%.sh}_$(date +%Y%m%d_%H%M%S).log"
readonly MAX_RETRIES=10
readonly RETRY_DELAY=15
readonly TIMEOUT=300    # 5 minutes max

# ====== LOGGING ======
log() {
    local level="$1"; local msg="$2"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $msg" | tee -a "$LOG_FILE"
}
info()  { log "INFO " "$1"; }
warn()  { log "WARN " "$1"; }
error() { log "ERROR" "$1" >&2; }

# ====== CLEANUP ======
cleanup() {
    info "Script exiting. Full log: $LOG_FILE"
}
trap cleanup EXIT

# ====== ARGUMENT VALIDATION ======
usage() {
    cat << EOF
Usage: $SCRIPT_NAME <pod-name> [namespace]
  pod-name   : Name of the pod to restart
  namespace  : Kubernetes namespace (default: default)
Examples:
  $SCRIPT_NAME my-app-pod-abc123
  $SCRIPT_NAME my-app-pod-abc123 production
EOF
    exit 1
}

[ $# -lt 1 ] && { error "No arguments provided"; usage; }

POD_NAME="$1"
NAMESPACE="${2:-default}"

# ====== MAIN LOGIC ======
info "=== Pod Restart Script ==="
info "Pod: $POD_NAME | Namespace: $NAMESPACE"
info "Max retries: $MAX_RETRIES | Delay: ${RETRY_DELAY}s"

# Check kubectl available
if ! command -v kubectl &>/dev/null; then
    warn "kubectl not found — running in SIMULATION MODE"
    info "In real usage: kubectl delete pod $POD_NAME -n $NAMESPACE"
    info "The pod controller (Deployment/StatefulSet) will recreate it"
    exit 0
fi

# Verify pod exists
if ! kubectl get pod "$POD_NAME" -n "$NAMESPACE" &>/dev/null; then
    error "Pod '$POD_NAME' not found in namespace '$NAMESPACE'"
    error "Available pods:"
    kubectl get pods -n "$NAMESPACE" | tee -a "$LOG_FILE"
    exit 1
fi

# Delete the pod (controller will recreate it)
info "Deleting pod to trigger restart..."
kubectl delete pod "$POD_NAME" -n "$NAMESPACE"

# Wait for new pod to appear
info "Waiting for replacement pod..."
sleep 5

# Retry loop — wait for Running state
attempt=1
start_time=$(date +%s)

while [ $attempt -le $MAX_RETRIES ]; do
    elapsed=$(( $(date +%s) - start_time ))
    
    if [ $elapsed -gt $TIMEOUT ]; then
        error "Timeout after ${TIMEOUT}s waiting for pod to be ready"
        exit 1
    fi
    
    info "Checking pod status (attempt $attempt/$MAX_RETRIES, ${elapsed}s elapsed)..."
    
    # Get pods with matching name prefix
    pod_status=$(kubectl get pods -n "$NAMESPACE" \
        --field-selector=status.phase=Running \
        -l "app=$(kubectl get pod $POD_NAME -n $NAMESPACE \
            -o jsonpath='{.metadata.labels.app}' 2>/dev/null || echo '')" \
        --no-headers 2>/dev/null | wc -l || echo "0")
    
    if [ "$pod_status" -gt "0" ]; then
        info "SUCCESS! Pod is running after $attempt attempt(s)"
        kubectl get pods -n "$NAMESPACE" | tee -a "$LOG_FILE"
        exit 0
    fi
    
    warn "Pod not ready yet. Waiting ${RETRY_DELAY}s..."
    sleep "$RETRY_DELAY"
    attempt=$((attempt + 1))
done

error "Pod did not become ready after $MAX_RETRIES retries"
exit 1