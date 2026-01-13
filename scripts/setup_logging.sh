#!/bin/bash

################################################################################
# Gaming Package Installation Log
# Keeps track of all modifications made
################################################################################

# Create log directory
mkdir -p logs

LOG_FILE="logs/installation_log_$(date +%Y%m%d_%H%M%S).log"

# Function to log
log_entry() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log_entry "=== Gaming Package Installation Started ==="
log_entry "System: $(uname -a)"
log_entry "Ubuntu Version: $(lsb_release -ds)"
log_entry "Kernel: $(uname -r)"
log_entry "CPU: $(cat /proc/cpuinfo | grep "model name" | head -1)"
log_entry "RAM: $(free -h | grep Mem)"
log_entry "GPU: $(lspci | grep -E 'VGA|3D')"
log_entry ""

log_entry "Installation started..."
log_entry "Log file: $LOG_FILE"
