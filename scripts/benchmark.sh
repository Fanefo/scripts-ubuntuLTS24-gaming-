#!/bin/bash

################################################################################
# Performance Testing Script
# Benchmarks your gaming performance before and after optimization
################################################################################

print_info() {
    echo "[BENCHMARK] $1"
}

print_info "Gaming Performance Benchmark Tool"
echo ""

# System Information
print_info "System Information:"
echo "CPU: $(cat /proc/cpuinfo | grep "model name" | head -1 | cut -d: -f2)"
echo "Cores: $(nproc)"
echo "RAM: $(free -h | grep Mem | awk '{print $2}')"
echo "GPU: $(lspci | grep -E 'VGA|3D' | cut -d: -f3)"
echo ""

# CPU Benchmark
print_info "Running CPU benchmark..."
if command -v sysbench &> /dev/null; then
    sysbench cpu --cpu-max-prime=20000 run
else
    print_info "sysbench not installed. Install with: sudo apt install sysbench"
fi

echo ""

# Memory Benchmark
print_info "Running Memory benchmark..."
if command -v sysbench &> /dev/null; then
    sysbench memory --memory-total-size=1G run
else
    print_info "sysbench not installed"
fi

echo ""

# Disk I/O Benchmark
print_info "Running Disk I/O benchmark..."
dd if=/dev/zero of=test_file bs=1G count=1 2>&1 | grep "copied"
dd if=test_file of=/dev/null 2>&1 | grep "copied"
rm -f test_file

echo ""

# Network Benchmark
print_info "Testing network latency..."
echo "Ping to 8.8.8.8 (Google):"
ping -c 4 8.8.8.8 | grep -E "(rtt|time=)"

echo ""
echo "Ping to 1.1.1.1 (Cloudflare):"
ping -c 4 1.1.1.1 | grep -E "(rtt|time=)"

echo ""

# FPS Test (if you have a game installed)
print_info "For gaming FPS benchmarks, use your specific game"
print_info "Example: glxgears, Phoronix Test Suite, or native game benchmarks"

echo ""
print_info "Benchmark completed!"
