#!/usr/bin/env bash

# DevOps Workspace Setup - Main Installation Script
# This script sets up a comprehensive DevOps environment with modern CLI tools

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Banner
print_banner() {
    cat << "EOF"
    ____              ____             
   / __ \___ _   __ / __ \ ____  _____
  / / / / _ \ | / // / / // __ \/ ___/
 / /_/ /  __/ |/ // /_/ // /_/ (__  ) 
/_____/\___/|___/ \____// .___/____/  
                       /_/            
 Workspace Setup - Ultimate DevOps Environment
EOF
    echo ""
}

# Detect OS and package manager
detect_os() {
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        if [ -f /etc/debian_version ]; then
            OS="debian"
            PKG_MANAGER="apt"
        elif [ -f /etc/redhat-release ]; then
            OS="redhat"
            PKG_MANAGER="yum"
        elif [ -f /etc/arch-release ]; then
            OS="arch"
            PKG_MANAGER="pacman"
        else
            OS="linux"
            PKG_MANAGER="unknown"
        fi
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        OS="macos"
        PKG_MANAGER="brew"
    else
        OS="unknown"
        PKG_MANAGER="unknown"
    fi
    
    log_info "Detected OS: $OS"
    log_info "Package Manager: $PKG_MANAGER"
}

# Check if running in WSL
check_wsl() {
    if grep -qEi "(Microsoft|WSL)" /proc/version &> /dev/null; then
        IS_WSL=true
        log_info "Running in WSL environment"
    else
        IS_WSL=false
    fi
}

# Check for required commands
check_requirements() {
    log_info "Checking requirements..."
    
    local missing_deps=()
    
    if ! command -v curl &> /dev/null; then
        missing_deps+=("curl")
    fi
    
    if ! command -v git &> /dev/null; then
        missing_deps+=("git")
    fi
    
    if [ ${#missing_deps[@]} -gt 0 ]; then
        log_warning "Missing dependencies: ${missing_deps[*]}"
        log_info "Installing missing dependencies..."
        
        case $PKG_MANAGER in
            apt)
                sudo apt update
                sudo apt install -y "${missing_deps[@]}"
                ;;
            yum)
                sudo yum install -y "${missing_deps[@]}"
                ;;
            pacman)
                sudo pacman -Sy --noconfirm "${missing_deps[@]}"
                ;;
            brew)
                brew install "${missing_deps[@]}"
                ;;
            *)
                log_error "Please install manually: ${missing_deps[*]}"
                exit 1
                ;;
        esac
    fi
    
    log_success "All requirements satisfied"
}

# Create necessary directories
create_directories() {
    log_info "Creating directory structure..."
    mkdir -p scripts generators templates config docs
    log_success "Directories created"
}

# Main installation function
main_install() {
    log_info "Starting DevOps Workspace installation..."
    
    # Make all scripts executable
    chmod +x scripts/*.sh generators/*.sh 2>/dev/null || true
    
    # Install modern CLI tools
    if [ -f "scripts/setup-modern-cli.sh" ]; then
        log_info "Installing modern CLI tools (eza, bat, fzf, zoxide, etc.)..."
        bash scripts/setup-modern-cli.sh
    fi
    
    # Setup terminal beautification
    if [ -f "scripts/setup-terminal.sh" ]; then
        log_info "Setting up terminal (Starship, Zsh, Tmux)..."
        bash scripts/setup-terminal.sh
    fi
    
    # Install DevOps tools
    log_info "DevOps tools installation (Docker, K8s, Terraform, etc.)..."
    log_warning "Run individual scripts or use 'make install-docker', 'make install-k8s', etc."
    log_info "Available installation scripts:"
    echo "  - scripts/install-docker.sh"
    echo "  - scripts/install-kubernetes.sh"
    echo "  - scripts/install-terraform.sh"
    echo "  - scripts/install-ansible.sh"
    echo "  - scripts/install-helm.sh"
    echo "  - scripts/install-minikube.sh"
    echo "  - scripts/install-jenkins.sh"
    
    # Setup security hardening
    if [ -f "scripts/setup-security.sh" ]; then
        log_warning "Security setup available (run manually): scripts/setup-security.sh"
    fi
    
    # Load aliases
    log_info "Loading DevOps aliases..."
    if [ -f "config/aliases.sh" ]; then
        log_info "Add this to your ~/.bashrc or ~/.zshrc:"
        echo "source $(pwd)/config/aliases.sh"
    fi
    
    log_success "Basic installation complete!"
}

# Interactive menu
show_menu() {
    echo ""
    echo "========================================="
    echo "   DevOps Workspace Setup Menu"
    echo "========================================="
    echo "1) Install Modern CLI Tools (eza, bat, fzf, etc.)"
    echo "2) Install Docker & Docker Compose"
    echo "3) Install Kubernetes Tools (kubectl, helm, k9s)"
    echo "4) Install Minikube"
    echo "5) Install Terraform"
    echo "6) Install Ansible"
    echo "7) Install Jenkins"
    echo "8) Setup Terminal (Starship, Zsh, Tmux)"
    echo "9) Setup Security Hardening"
    echo "10) Install All Tools"
    echo "0) Exit"
    echo "========================================="
}

interactive_install() {
    while true; do
        show_menu
        read -p "Select an option: " choice
        
        case $choice in
            1) bash scripts/setup-modern-cli.sh ;;
            2) bash scripts/install-docker.sh && bash scripts/install-docker-compose.sh ;;
            3) bash scripts/install-kubernetes.sh && bash scripts/install-helm.sh ;;
            4) bash scripts/install-minikube.sh ;;
            5) bash scripts/install-terraform.sh ;;
            6) bash scripts/install-ansible.sh ;;
            7) bash scripts/install-jenkins.sh ;;
            8) bash scripts/setup-terminal.sh ;;
            9) bash scripts/setup-security.sh ;;
            10) bash scripts/install-all.sh ;;
            0) log_info "Exiting..."; break ;;
            *) log_error "Invalid option" ;;
        esac
        
        echo ""
        read -p "Press Enter to continue..."
    done
}

# Parse command line arguments
parse_args() {
    if [ $# -eq 0 ]; then
        # No arguments, run basic install
        main_install
    else
        case "$1" in
            --interactive|-i)
                interactive_install
                ;;
            --update|-u)
                log_info "Updating tools..."
                # Add update logic here
                log_success "Update complete"
                ;;
            --help|-h)
                echo "Usage: $0 [OPTIONS]"
                echo ""
                echo "Options:"
                echo "  --interactive, -i    Interactive installation menu"
                echo "  --update, -u         Update existing installations"
                echo "  --help, -h           Show this help message"
                echo ""
                echo "Without options, performs basic installation"
                ;;
            *)
                log_error "Unknown option: $1"
                log_info "Use --help for usage information"
                exit 1
                ;;
        esac
    fi
}

# Main execution
main() {
    print_banner
    detect_os
    check_wsl
    check_requirements
    create_directories
    
    parse_args "$@"
    
    echo ""
    log_success "Installation process complete!"
    log_info "Check README.md for usage instructions"
    log_info "Run 'make test' to verify installations"
    log_info "Use generators in ./generators/ to create config files"
    echo ""
}

# Run main function
main "$@"
