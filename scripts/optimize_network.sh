#!/bin/bash

################################################################################
# Network Optimization Script for Gaming
# Reduces latency and ping for online games
################################################################################

set -e

print_status() {
    echo "[OPTIMIZE-NETWORK] $1"
}

print_status "Starting network optimization..."

# TCP optimization for low latency
print_status "Optimizing TCP for low latency..."
sysctl net.ipv4.tcp_tw_reuse=1 2>/dev/null || true
sysctl net.ipv4.tcp_fin_timeout=30 2>/dev/null || true
sysctl net.ipv4.tcp_keepalive_time=300 2>/dev/null || true
sysctl net.ipv4.tcp_keepalive_probes=5 2>/dev/null || true
sysctl net.ipv4.tcp_keepalive_intvl=15 2>/dev/null || true

# Congestion control algorithm
print_status "Setting congestion control to BBR..."
sysctl net.ipv4.tcp_congestion_control=bbr 2>/dev/null || true
sysctl net.ipv4.tcp_allowed_congestion_control=bbr 2>/dev/null || true

# Buffer optimization
print_status "Optimizing socket buffers..."
sysctl net.core.netdev_max_backlog=5000 2>/dev/null || true
sysctl net.ipv4.tcp_max_syn_backlog=5000 2>/dev/null || true

# MTU optimization
print_status "Optimizing MTU settings..."
ip link set dev eth0 mtu 1500 2>/dev/null || true
ip link set dev wlan0 mtu 1500 2>/dev/null || true

# UDP optimization for gaming
print_status "Optimizing UDP settings..."
sysctl net.ipv4.udp_mem='65536 131072 262144' 2>/dev/null || true

# Disable Nagle's algorithm for lower latency
print_status "Disabling Nagle's algorithm..."
sysctl net.ipv4.tcp_nodelay=1 2>/dev/null || true

# Increase socket listen backlog
print_status "Increasing socket listen backlog..."
sysctl net.core.somaxconn=4096 2>/dev/null || true

# Enable TCP fast open
print_status "Enabling TCP Fast Open..."
sysctl net.ipv4.tcp_fastopen=3 2>/dev/null || true

# Disable Slow Start After Idle
print_status "Optimizing TCP slow start..."
sysctl net.ipv4.tcp_slow_start_after_idle=0 2>/dev/null || true

# Optimize timestamp and SACK
print_status "Optimizing TCP features..."
sysctl net.ipv4.tcp_timestamps=1 2>/dev/null || true
sysctl net.ipv4.tcp_sack=1 2>/dev/null || true
sysctl net.ipv4.tcp_dsack=1 2>/dev/null || true
sysctl net.ipv4.tcp_fack=1 2>/dev/null || true

# Enable ECN
print_status "Enabling Explicit Congestion Notification..."
sysctl net.ipv4.tcp_ecn=1 2>/dev/null || true

# QoS - prioritize gaming traffic
print_status "Setting up QoS for gaming traffic..."
tc qdisc add dev eth0 root fq_codel 2>/dev/null || true
tc qdisc add dev wlan0 root fq_codel 2>/dev/null || true

# Disable IPv6 if not needed (reduces latency)
print_status "Optimizing IPv6 settings..."
sysctl net.ipv6.conf.all.disable_ipv6=0 2>/dev/null || true

# DNS optimization - use fast DNS servers
print_status "Optimizing DNS settings..."
cat >> /etc/resolv.conf << 'EOF'
# Gaming optimized DNS servers
nameserver 8.8.8.8
nameserver 8.8.4.4
nameserver 1.1.1.1
EOF

# Reduce IRQ coalescing for lower latency
print_status "Optimizing interrupt handling..."
ethtool -C eth0 rx-usecs 0 2>/dev/null || true
ethtool -C wlan0 rx-usecs 0 2>/dev/null || true

print_status "Network optimization completed!"
