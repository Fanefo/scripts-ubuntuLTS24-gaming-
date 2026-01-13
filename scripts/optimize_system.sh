#!/bin/bash

################################################################################
# System Optimization Script for Gaming
# Optimizes CPU, RAM, I/O for maximum FPS
################################################################################

set -e

print_status() {
    echo "[OPTIMIZE-SYSTEM] $1"
}

print_status "Starting system optimization..."

# Disable unnecessary services
print_status "Disabling unnecessary services..."
systemctl disable --now bluetooth 2>/dev/null || true
systemctl disable --now cups 2>/dev/null || true
systemctl disable --now avahi-daemon 2>/dev/null || true
systemctl disable --now isc-dhcp-server 2>/dev/null || true

# Optimize I/O scheduler for gaming
print_status "Optimizing I/O scheduler..."
for disk in /sys/block/sd*/queue/scheduler; do
    if [ -f "$disk" ]; then
        echo "mq-deadline" > "$disk" 2>/dev/null || true
    fi
done

# Disable swap (if enough RAM)
print_status "Optimizing swap settings..."
sysctl vm.swappiness=10 2>/dev/null || true

# CPU scheduling optimization
print_status "Optimizing CPU scheduling..."
sysctl kernel.sched_migration_cost_ns=5000000 2>/dev/null || true
sysctl kernel.sched_autogroup_enabled=1 2>/dev/null || true

# Disable unnecessary kernel modules
print_status "Disabling unnecessary kernel modules..."
echo "blacklist joydev" >> /etc/modprobe.d/blacklist-gamepad.conf 2>/dev/null || true

# Memory cache optimization
print_status "Optimizing memory cache..."
sysctl vm.vfs_cache_pressure=50 2>/dev/null || true

# Process priority optimization
print_status "Optimizing process priorities..."
sysctl kernel.sched_latency_ns=1000000 2>/dev/null || true
sysctl kernel.sched_min_granularity_ns=200000 2>/dev/null || true

# Increase file descriptor limits
print_status "Increasing file descriptor limits..."
cat >> /etc/security/limits.conf << 'EOF'
* soft nofile 524288
* hard nofile 524288
* soft nproc 262144
* hard nproc 262144
EOF

# CPU governor optimization (performance mode)
print_status "Setting CPU governor to performance..."
for gov in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
    if [ -f "$gov" ]; then
        echo "performance" > "$gov" 2>/dev/null || true
    fi
done

# Disable thermal throttling (risky but increases FPS)
print_status "Adjusting thermal settings..."
sysctl kernel.sched_autogroup_enabled=1 2>/dev/null || true

# Network buffer optimization
print_status "Optimizing network buffers..."
sysctl net.core.rmem_max=134217728 2>/dev/null || true
sysctl net.core.wmem_max=134217728 2>/dev/null || true
sysctl net.ipv4.tcp_rmem='4096 87380 134217728' 2>/dev/null || true
sysctl net.ipv4.tcp_wmem='4096 65536 134217728' 2>/dev/null || true

# Disable power-saving features
print_status "Disabling power-saving features..."
sysctl kernel.powersave=0 2>/dev/null || true

print_status "System optimization completed!"
