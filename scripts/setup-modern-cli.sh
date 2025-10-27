#!/usr/bin/env bash

# Modern CLI Tools Installation Script
# Installs: eza, bat, fzf, zoxide, ripgrep, fd, delta, dust, duf, procs, bottom

set -e

echo "🛠️  Installing Modern CLI Tools..."

# Detect OS
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if [ -f /etc/debian_version ]; then
        PKG_MANAGER="apt"
    elif [ -f /etc/redhat-release ]; then
        PKG_MANAGER="yum"
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    PKG_MANAGER="brew"
fi

install_cargo_tools() {
    echo "Installing Rust toolchain for CLI tools..."
    if ! command -v cargo &> /dev/null; then
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
        source "$HOME/.cargo/env"
    fi
    
    # Install tools via cargo
    cargo install eza bat-extras ripgrep fd-find procs bottom du-dust
}

install_via_package_manager() {
    case $PKG_MANAGER in
        apt)
            sudo apt update
            sudo apt install -y ripgrep fd-find bat exa fzf
            ;;
        yum)
            sudo yum install -y ripgrep fd-find bat fzf
            ;;
        brew)
            brew install eza bat fzf zoxide ripgrep fd delta dust duf procs bottom
            ;;
    esac
}

# fzf
echo "Installing fzf..."
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install --all

# zoxide
echo "Installing zoxide..."
curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash

# Install via package manager or cargo
if [ "$PKG_MANAGER" == "brew" ]; then
    install_via_package_manager
else
    # For Linux, try package manager first, fall back to cargo
    install_via_package_manager || install_cargo_tools
fi

echo "✅ Modern CLI tools installed!"
echo "Add these to your shell config:"
echo '  eval "$(zoxide init bash)"  # or zsh'
echo '  eval "$(starship init bash)" # if using starship'
