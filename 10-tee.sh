# ✔ Show logs in terminal
# ✔ Save logs in a file
# ✔ Add timestamp
# ✔ Add log level (INFO/WARN/ERROR)
# log_info "hello"
#    ↓
# log "INFO" "hello"
#    ↓
# echo "[time] [INFO] hello"
#    ↓
# tee → print + save
#!/bin/bash
LOG_FILE="/tmp/deploy_$(date +%Y%m%d_%H%M%S).log"

log(){
    local level="$1"
    local message="$2"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] [$level] $message" | tee -a "$LOG_FILE"
}

log_info() { log "INFO" "$1"; }
log_warn() { log "WARNING" "$1" >&2; }
log_error() { log "ERROR" "$1" >&2; }

# Usage:
log_info "Deployment started"
log_warn "Config file is using defaults"
log_error "Cannot connect to database"
log_info "Log file: $LOG_FILE"
