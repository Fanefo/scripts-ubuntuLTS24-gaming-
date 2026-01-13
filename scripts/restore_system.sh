#!/bin/bash

################################################################################
# Full System Restore Script
# Revertes all optimizations to default Ubuntu settings
################################################################################

set -e

print_info() {
    echo "[RESTORE] $1"
}

print_warning() {
    echo "[WARNING] $1"
}

print_success() {
    echo "[SUCCESS] $1"
}

print_warning "This script will restore your system to default Ubuntu settings"
read -p "Are you sure you want to continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_info "Cancelled."
    exit 1
fi

print_info "Starting system restore..."

# Restore default sysctl settings
print_info "Restoring kernel parameters..."
sysctl -p /etc/sysctl.conf 2>/dev/null || true

# Reset network settings
print_info "Restoring network settings..."
sysctl net.ipv4.tcp_congestion_control=cubic 2>/dev/null || true
sysctl net.ipv4.tcp_tw_reuse=0 2>/dev/null || true
sysctl net.ipv4.tcp_nodelay=0 2>/dev/null || true

# Reset CPU governor to powersave
print_info "Restoring CPU governor..."
for gov in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
    if [ -f "$gov" ]; then
        echo "powersave" > "$gov" 2>/dev/null || true
    fi
done

# Re-enable disabled services
print_info "Re-enabling system services..."
systemctl enable --now bluetooth 2>/dev/null || true
systemctl enable --now cups 2>/dev/null || true
systemctl enable --now avahi-daemon 2>/dev/null || true

# Remove custom limits.conf entries
print_info "Restoring file descriptor limits..."
cp /etc/security/limits.conf /etc/security/limits.conf.backup
grep -v "nofile\|rtprio\|memlock" /etc/security/limits.conf.backup > /etc/security/limits.conf || true

# Restore I/O scheduler
print_info "Restoring I/O scheduler..."
for disk in /sys/block/sd*/queue/scheduler; do
    if [ -f "$disk" ]; then
        echo "mq-deadline" > "$disk" 2>/dev/null || true
    fi
done

# Restore swap settings
print_info "Restoring swap settings..."
sysctl vm.swappiness=60 2>/dev/null || true

# Restore DNS
print_info "Restoring DNS settings..."
systemctl restart systemd-resolved 2>/dev/null || true

print_success "System restore completed!"
print_info "Recommended: Reboot your system"
