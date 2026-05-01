#!/bin/bash
# Script: 05_process_checker.sh
# Purpose: Check if a process is running on this machine

PROCESS_NAME="$1"

if [ -z "$PROCESS_NAME" ]; then
    echo "Usage: $0 <process-name>"
    echo "Example: $0 nginx"
    exit 1
fi

echo "Checking if '$PROCESS_NAME' is running..."

# pgrep finds processes by name, returns PIDs
if pgrep -x "$PROCESS_NAME" > /dev/null 2>&1; then
    # Get the PID(s)
    pids=$(pgrep -x "$PROCESS_NAME")
    pid_count=$(pgrep -x "$PROCESS_NAME" | wc -l)
    
    echo "[RUNNING] $PROCESS_NAME is running"
    echo "[PID(s)] $pids"
    echo "[COUNT] $pid_count instance(s) running"
    
    # Get memory usage
    echo ""
    echo "[MEMORY USAGE]"
    ps -p $pids -o pid,ppid,%cpu,%mem,cmd 2>/dev/null | head -7
    
    exit 0
else
    echo "[NOT RUNNING] $PROCESS_NAME is not running"
    exit 1
fi