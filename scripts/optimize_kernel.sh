#!/bin/bash

################################################################################
# Kernel & Graphics Optimization Script
# Optimizes kernel parameters and graphics rendering for gaming
################################################################################

set -e

print_status() {
    echo "[OPTIMIZE-KERNEL] $1"
}

print_status "Starting kernel optimization..."

# Increase kernel timer frequency
print_status "Optimizing kernel timer settings..."
sysctl kernel.sched_wakeup_granularity_ns=1000000 2>/dev/null || true

# Optimize page cache
print_status "Optimizing page cache..."
sysctl vm.page-cluster=0 2>/dev/null || true

# Reduce latency for scheduling
print_status "Reducing scheduling latency..."
sysctl kernel.sched_migration_cost_ns=500000 2>/dev/null || true
sysctl kernel.sched_latency_ns=1000000 2>/dev/null || true
sysctl kernel.sched_min_granularity_ns=500000 2>/dev/null || true

# Optimize zone reclaim
print_status "Optimizing zone reclaim..."
sysctl vm.zone_reclaim_mode=0 2>/dev/null || true

# Increase max watched file descriptors
print_status "Increasing inotify limits..."
sysctl fs.inotify.max_user_watches=524288 2>/dev/null || true
sysctl fs.inotify.max_user_instances=8192 2>/dev/null || true
sysctl fs.inotify.max_queued_events=32768 2>/dev/null || true

# Disable ASLR for gaming
print_status "Adjusting ASLR settings..."
sysctl kernel.randomize_va_space=1 2>/dev/null || true

# Enable memory overcommit for games with large memory footprint
print_status "Optimizing memory overcommit..."
sysctl vm.overcommit_memory=1 2>/dev/null || true

# Transparent huge pages
print_status "Optimizing transparent huge pages..."
echo madvise > /sys/kernel/mm/transparent_hugepage/enabled 2>/dev/null || true

# Disable kernel panic on OOM
print_status "Adjusting panic settings..."
sysctl kernel.panic_on_oom=0 2>/dev/null || true

# Optimize CPU affinity for gaming threads
print_status "Setting up CPU affinity..."
sysctl kernel.sched_load_balance=1 2>/dev/null || true

# Disable kswapd reclaim
print_status "Optimizing memory reclaim..."
sysctl vm.watermark_scale_factor=125 2>/dev/null || true

# Graphics optimization
print_status "Optimizing graphics settings..."

# Enable DRM (Direct Rendering Manager) optimization
sysctl drm.kernel_modesetting=1 2>/dev/null || true

# Set audio to real-time priority
print_status "Setting real-time priority for audio..."
cat >> /etc/security/limits.conf << 'EOF'
@audio - rtprio 99
@audio - memlock unlimited
EOF

# Optimize graphics memory
sysctl vm.mmap_min_addr=65536 2>/dev/null || true

# Preload common libraries
print_status "Optimizing library loading..."
sysctl kernel.unprivileged_userns_clone=1 2>/dev/null || true

# Set dirty page writeback optimization
print_status "Optimizing writeback..."
sysctl vm.dirty_ratio=10 2>/dev/null || true
sysctl vm.dirty_background_ratio=5 2>/dev/null || true
sysctl vm.dirty_writeback_centisecs=1500 2>/dev/null || true

# Optimize hugetlbfs for gaming
print_status "Configuring huge pages..."
echo 256 > /proc/sys/vm/nr_hugepages 2>/dev/null || true

# Disable CPU frequency scaling (if not using laptop)
print_status "Optimizing CPU frequency..."
for file in /sys/devices/system/cpu/cpu*/cpufreq/scaling_max_freq; do
    if [ -f "$file" ]; then
        cat /proc/cpuinfo | grep "max MHz" | head -1 | awk '{print $4*1000}' > "$file" 2>/dev/null || true
    fi
done

print_status "Kernel optimization completed!"
