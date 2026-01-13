#!/bin/bash

################################################################################
# Useful Gaming Commands Reference
# Handy commands for gaming optimization and monitoring
################################################################################

echo "=== GAMING COMMANDS REFERENCE ==="
echo ""

# MONITORING COMMANDS
echo "📊 MONITORING COMMANDS:"
echo "  htop                           # CPU/RAM monitoring"
echo "  watch -n 1 nvidia-smi         # GPU monitoring (NVIDIA)"
echo "  watch -n 1 'radeontop'        # GPU monitoring (AMD)"
echo "  watch -n 1 'glxinfo | grep FPS' # OpenGL FPS counter"
echo ""

# NETWORK COMMANDS
echo "🌐 NETWORK COMMANDS:"
echo "  ping 8.8.8.8                  # Test ping to Google"
echo "  mtr google.com                # Network route analysis"
echo "  iftop                         # Network traffic monitor"
echo "  speedtest-cli                 # Speed test"
echo ""

# GPU COMMANDS (NVIDIA)
echo "🎮 GPU COMMANDS (NVIDIA):"
echo "  nvidia-smi                    # GPU status"
echo "  nvidia-smi -pm 1              # Enable persistence mode"
echo "  nvidia-smi -lgc 2500          # Set GPU clock"
echo "  nvidia-smi dmon -s pucvmet    # Detailed GPU monitor"
echo ""

# CPU COMMANDS
echo "💻 CPU COMMANDS:"
echo "  cat /proc/cpuinfo              # CPU info"
echo "  stress-ng --cpu 4 --timeout 10s # CPU stress test"
echo "  cpupower frequency-info        # CPU frequency info"
echo "  echo performance > /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor"
echo ""

# DISK COMMANDS
echo "💾 DISK COMMANDS:"
echo "  iostat -x 1                    # Disk I/O stats"
echo "  iotop                         # Disk usage monitor"
echo "  fio --name=test --ioengine=libaio --direct=1 # Disk benchmark"
echo ""

# AUDIO COMMANDS
echo "🔊 AUDIO COMMANDS:"
echo "  pavucontrol                    # PulseAudio volume control"
echo "  alsamixer                      # ALSA mixer"
echo "  systemctl restart --user pulseaudio # Restart audio"
echo ""

# GAME LAUNCHERS
echo "🎮 GAME LAUNCHERS:"
echo "  steam                          # Start Steam"
echo "  discord                        # Start Discord"
echo "  lutris                         # Start Lutris"
echo ""

# PERFORMANCE TUNING
echo "⚙️  PERFORMANCE TUNING:"
echo "  sudo sysctl -p                 # Apply sysctl settings"
echo "  sudo bash scripts/optimize_system.sh # Run all optimizations"
echo "  sudo bash scripts/start_gaming_mode.sh [PID] # Gaming mode"
echo ""

# LOGGING
echo "📝 LOGGING:"
echo "  journalctl -xe                 # System logs"
echo "  dmesg | tail -50               # Kernel logs"
echo "  cat logs/installation_log*     # Installation logs"
echo ""

# BENCHMARKING
echo "📈 BENCHMARKING:"
echo "  glxgears                       # OpenGL benchmark"
echo "  glmark2                        # 3D graphics benchmark"
echo "  sysbench cpu run               # CPU benchmark"
echo "  bash scripts/benchmark.sh      # Full benchmark"
echo ""

# WINE/PROTON COMMANDS
echo "🍷 WINE/PROTON COMMANDS:"
echo "  wine --version                 # Check Wine version"
echo "  protontricks --list-installed  # List installed games"
echo "  PROTON_LOG=1 proton run game.exe # Debug game"
echo ""

# USEFUL ALIASES TO ADD TO ~/.bashrc
echo "📌 ALIASES TO ADD (copy to ~/.bashrc):"
echo ""
echo "# Gaming aliases"
echo "alias monitor-cpu='watch -n 1 top -bn1 -u \$USER | head -20'"
echo "alias monitor-gpu='watch -n 1 nvidia-smi'"
echo "alias test-ping='watch -n 1 ping -c 1 8.8.8.8'"
echo "alias gaming-mode='sudo bash ~/Documents/scripts-ubuntuLTS24\(gaming\)/scripts/start_gaming_mode.sh'"
echo "alias install-gaming='sudo bash ~/Documents/scripts-ubuntuLTS24\(gaming\)/install_gaming_package.sh'"
echo ""

echo "=== END OF COMMANDS REFERENCE ==="
