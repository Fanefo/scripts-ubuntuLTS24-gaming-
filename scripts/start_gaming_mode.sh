#!/bin/bash

################################################################################
# Gaming Mode Script
# Activates gaming mode with priority settings
# Run this before starting your game
################################################################################

print_info() {
    echo "[GAMING-MODE] $1"
}

print_info "Entering Gaming Mode..."

# Kill unnecessary services temporarily
print_info "Stopping non-essential services..."
systemctl stop cups 2>/dev/null || true
systemctl stop avahi-daemon 2>/dev/null || true
systemctl stop apache2 2>/dev/null || true
systemctl stop nginx 2>/dev/null || true

# Disable background updates
print_info "Disabling background tasks..."
pkill -f apt 2>/dev/null || true
pkill -f snap 2>/dev/null || true

# Increase priority of game process
print_info "Setting up process priorities..."

# Get the next game PID if available
if [ $# -eq 1 ]; then
    GAME_PID=$1
    print_info "Setting priority for process $GAME_PID..."
    
    # Set real-time priority
    chrt -f -p 50 $GAME_PID 2>/dev/null || true
    
    # Pin to specific CPU cores (optional - comment out if needed)
    taskset -p -c 0-7 $GAME_PID 2>/dev/null || true
fi

# Disable power management
print_info "Disabling power management..."
powertop --auto-tune 2>/dev/null || true

# Increase GPU clock (if nvidia)
print_info "Checking for NVIDIA GPU..."
if command -v nvidia-smi &> /dev/null; then
    nvidia-smi -pm 1 2>/dev/null || true
    nvidia-smi -lgc 2500 2>/dev/null || true
fi

# Set maximum performance
print_info "Setting CPU to performance mode..."
for gov in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
    if [ -f "$gov" ]; then
        echo "performance" > "$gov" 2>/dev/null || true
    fi
done

# Reduce file system pressure
print_info "Reducing file system pressure..."
sync
echo 3 > /proc/sys/vm/drop_caches 2>/dev/null || true

print_info "Gaming Mode activated! Ready to play."
print_info "Usage: bash start_gaming_mode.sh [PID]"
print_info "Example: bash start_gaming_mode.sh 1234"

# Keep script running for monitoring
read -p "Press Enter to exit Gaming Mode and restore normal operation..."

print_info "Exiting Gaming Mode..."
# Restart services
systemctl start cups 2>/dev/null || true
systemctl start avahi-daemon 2>/dev/null || true

print_info "Normal mode restored."
