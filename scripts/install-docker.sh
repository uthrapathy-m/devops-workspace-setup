#!/usr/bin/env bash

# Docker Installation Script
# Supports Ubuntu, Debian, CentOS, Fedora, and macOS

set -e

echo "🐳 Installing Docker..."

# Detect OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "macOS detected. Please install Docker Desktop from:"
    echo "https://www.docker.com/products/docker-desktop"
    exit 0
fi

if [ -f /etc/debian_version ]; then
    # Debian/Ubuntu
    echo "Debian/Ubuntu detected"
    
    # Remove old versions
    sudo apt-get remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true
    
    # Install dependencies
    sudo apt-get update
    sudo apt-get install -y \
        ca-certificates \
        curl \
        gnupg \
        lsb-release
    
    # Add Docker's official GPG key
    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
        sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    
    # Set up repository
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
      $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    
    # Install Docker Engine
    sudo apt-get update
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    
elif [ -f /etc/redhat-release ]; then
    # CentOS/RHEL/Fedora
    echo "CentOS/RHEL/Fedora detected"
    
    # Remove old versions
    sudo yum remove -y docker docker-client docker-client-latest docker-common docker-latest \
        docker-latest-logrotate docker-logrotate docker-engine 2>/dev/null || true
    
    # Install dependencies
    sudo yum install -y yum-utils
    
    # Add Docker repository
    sudo yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
    
    # Install Docker Engine
    sudo yum install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi

# Start and enable Docker
sudo systemctl start docker
sudo systemctl enable docker

# Add current user to docker group
sudo usermod -aG docker $USER

echo "✅ Docker installed successfully!"
echo ""
echo "⚠️  You need to log out and back in for group changes to take effect"
echo "Or run: newgrp docker"
echo ""
echo "Test Docker: docker run hello-world"
