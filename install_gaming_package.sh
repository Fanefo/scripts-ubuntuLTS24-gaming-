#!/bin/bash

################################################################################
# Gaming Optimization Package for Ubuntu 24 LTS
# Complete setup script for gaming environment
# Author: Gaming Pack Installer
# Date: 2026
################################################################################

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
check_root() {
    if [[ $EUID -ne 0 ]]; then
        print_error "This script must be run as root (use sudo)"
        exit 1
    fi
}

# Update system
update_system() {
    print_info "Updating system packages..."
    apt update
    apt upgrade -y
    apt autoremove -y
    print_success "System updated"
}

# Install gaming software
install_gaming_software() {
    print_info "Installing gaming software..."
    
    # Steam
    print_info "Installing Steam..."
    apt install -y steam-devices
    print_success "Steam dependencies installed"
    
    # Discord
    print_info "Installing Discord..."
    apt install -y discord
    print_success "Discord installed"
    
    # OBS Studio (streaming/recording)
    print_info "Installing OBS Studio..."
    apt install -y obs-studio
    print_success "OBS Studio installed"
    
    # Lutris (gaming platform)
    print_info "Installing Lutris..."
    apt install -y lutris
    print_success "Lutris installed"
    
    # Wine & DXVK
    print_info "Installing Wine..."
    apt install -y wine wine32 wine64
    print_success "Wine installed"
    
    # Proton tools
    print_info "Installing Proton tools..."
    apt install -y protontricks
    print_success "Proton tools installed"
    
    # Vulkan drivers
    print_info "Installing Vulkan drivers..."
    apt install -y vulkan-tools libvulkan1
    print_success "Vulkan drivers installed"
    
    # GPU drivers (you can select based on your GPU)
    print_info "Installing common GPU drivers..."
    apt install -y mesa-vulkan-drivers libgl1-mesa-glx
    print_success "GPU drivers installed"
    
    # Audio tools
    print_info "Installing audio tools..."
    apt install -y pulseaudio pulseaudio-utils
    print_success "Audio tools installed"
}

# Run system optimization
run_system_optimization() {
    print_info "Running system optimization scripts..."
    
    if [ -f "./scripts/optimize_system.sh" ]; then
        bash ./scripts/optimize_system.sh
        print_success "System optimization completed"
    else
        print_warning "System optimization script not found"
    fi
}

# Run network optimization
run_network_optimization() {
    print_info "Running network optimization..."
    
    if [ -f "./scripts/optimize_network.sh" ]; then
        bash ./scripts/optimize_network.sh
        print_success "Network optimization completed"
    else
        print_warning "Network optimization script not found"
    fi
}

# Run kernel optimization
run_kernel_optimization() {
    print_info "Running kernel optimization..."
    
    if [ -f "./scripts/optimize_kernel.sh" ]; then
        bash ./scripts/optimize_kernel.sh
        print_success "Kernel optimization completed"
    else
        print_warning "Kernel optimization script not found"
    fi
}

# Main installation flow
main() {
    clear
    echo -e "${BLUE}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║     Gaming Optimization Package for Ubuntu 24 LTS          ║"
    echo "║              FPS & Latency Optimization                    ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    check_root
    
    print_info "Starting gaming package installation..."
    
    update_system
    install_gaming_software
    run_system_optimization
    run_network_optimization
    run_kernel_optimization
    
    echo ""
    echo -e "${GREEN}╔════════════════════════════════════════════════════════════╗"
    echo "║    Installation completed successfully!                    ║"
    echo "║                                                            ║"
    echo "║  Your system is now optimized for gaming!                 ║"
    echo "║  Recommended: Reboot your system for best results         ║"
    echo "╚════════════════════════════════════════════════════════════╝${NC}"
    
    read -p "Do you want to reboot now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        reboot
    fi
}

# Run main function
main "$@"
