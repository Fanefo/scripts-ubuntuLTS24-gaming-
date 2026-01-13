#!/bin/bash

################################################################################
# GPU Drivers Installation Script
# Installs optimal drivers for gaming (NVIDIA or AMD)
################################################################################

set -e

print_info() {
    echo "[DRIVERS] $1"
}

print_info "GPU Drivers Installation Script"
echo ""
echo "Select your GPU:"
echo "1) NVIDIA"
echo "2) AMD"
echo "3) Intel"
echo "4) Skip driver installation"
read -p "Enter choice [1-4]: " choice

case $choice in
    1)
        print_info "Installing NVIDIA drivers..."
        apt update
        apt install -y nvidia-driver-535
        apt install -y nvidia-cuda-toolkit
        print_info "NVIDIA drivers installed"
        ;;
    2)
        print_info "Installing AMD drivers..."
        apt update
        apt install -y amdgpu-core
        apt install -y vulkan-radeon
        print_info "AMD drivers installed"
        ;;
    3)
        print_info "Installing Intel drivers..."
        apt update
        apt install -y intel-media-driver
        apt install -y intel-gpu-tools
        print_info "Intel drivers installed"
        ;;
    4)
        print_info "Skipping driver installation"
        ;;
    *)
        print_info "Invalid choice"
        exit 1
        ;;
esac

print_info "Drivers installation completed!"
