# 🔧 Troubleshooting Guide

Common issues and solutions for the DevOps Workspace Setup.

## 📋 Table of Contents

- [Installation Issues](#installation-issues)
- [Docker Issues](#docker-issues)
- [Kubernetes Issues](#kubernetes-issues)
- [SSH & Security Issues](#ssh--security-issues)
- [Terminal & Shell Issues](#terminal--shell-issues)
- [Network Issues](#network-issues)
- [General Tips](#general-tips)

## 🔨 Installation Issues

### Permission Denied Errors

**Problem**: `Permission denied` when running installation scripts

**Solution**:
```bash
# Make script executable
chmod +x install.sh

# Or run with bash
bash install.sh

# For system-wide installations, use sudo
sudo bash install.sh
```

### Package Manager Not Found

**Problem**: `apt-get: command not found` or `yum: command not found`

**Solution**:
The script should auto-detect your package manager. If it fails:
```bash
# Check your distribution
cat /etc/os-release

# Manually use the correct package manager
# Debian/Ubuntu
sudo apt update && sudo apt install <package>

# CentOS/RHEL/Fedora
sudo yum install <package>  # or dnf on newer versions

# Arch
sudo pacman -S <package>

# macOS
brew install <package>
```

### WSL-Specific Issues

**Problem**: Installation fails on Windows WSL

**Solution**:
```bash
# Update WSL
wsl --update

# Ensure systemd is enabled (WSL 2)
echo -e "[boot]\nsystemd=true" | sudo tee -a /etc/wsl.conf

# Restart WSL
wsl --shutdown
# Reopen WSL terminal

# Check systemd status
systemctl --version
```

## 🐳 Docker Issues

### Docker Daemon Not Running

**Problem**: `Cannot connect to the Docker daemon`

**Solution**:
```bash
# Start Docker service
sudo systemctl start docker
sudo systemctl enable docker

# Check status
sudo systemctl status docker

# WSL2: Ensure Docker Desktop is running

# Check Docker socket permissions
sudo chmod 666 /var/run/docker.sock
# Or add user to docker group
sudo usermod -aG docker $USER
newgrp docker
```

### Docker Compose Command Not Found

**Problem**: `docker-compose: command not found`

**Solution**:
```bash
# Option 1: Install docker-compose separately
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Option 2: Use docker compose (v2, built into Docker)
docker compose version

# Create alias if needed
alias docker-compose='docker compose'
```

### Port Already in Use

**Problem**: `Bind for 0.0.0.0:8080 failed: port is already allocated`

**Solution**:
```bash
# Find process using port
sudo lsof -i :8080
# Or
sudo netstat -tulpn | grep 8080

# Kill the process
sudo kill -9 <PID>

# Or change port in docker-compose.yml
ports:
  - "8081:8080"  # Use different host port
```

### Docker Build Fails with Out of Memory

**Problem**: Docker build fails with OOM errors

**Solution**:
```bash
# Increase Docker memory (Docker Desktop)
# Settings → Resources → Advanced → Memory

# Or use build arguments to limit parallelism
docker build --build-arg JOBS=1 .

# Clean up to free space
docker system prune -a
docker volume prune
```

## ☸️ Kubernetes Issues

### kubectl Not Found

**Problem**: `kubectl: command not found`

**Solution**:
```bash
# Install kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Verify
kubectl version --client
```

### Minikube Won't Start

**Problem**: `minikube start` fails

**Solution**:
```bash
# Delete existing cluster and start fresh
minikube delete
minikube start

# Specify driver explicitly
minikube start --driver=docker
# Or
minikube start --driver=virtualbox

# Check status
minikube status

# View logs
minikube logs
```

### Context Not Set

**Problem**: `The connection to the server localhost:8080 was refused`

**Solution**:
```bash
# List contexts
kubectl config get-contexts

# Set context
kubectl config use-context minikube

# Or set kubeconfig
export KUBECONFIG=~/.kube/config

# Verify connection
kubectl cluster-info
```

### Helm Release Fails

**Problem**: `Error: release <name> failed`

**Solution**:
```bash
# Check helm release status
helm list -a

# Get release history
helm history <release-name>

# Rollback if needed
helm rollback <release-name> <revision>

# Delete stuck release
helm delete <release-name> --no-hooks

# Force delete if necessary
kubectl delete secret -n <namespace> sh.helm.release.v1.<release-name>.v<revision>
```

### Pod Stuck in Pending

**Problem**: Pods stay in `Pending` state

**Solution**:
```bash
# Describe pod to see events
kubectl describe pod <pod-name>

# Common causes:
# 1. Insufficient resources
kubectl top nodes
kubectl describe nodes

# 2. PVC not bound
kubectl get pvc

# 3. Node selector/affinity issues
kubectl get nodes --show-labels

# 4. Resource quotas
kubectl get resourcequota -n <namespace>
```

## 🔐 SSH & Security Issues

### SSH Permission Denied (publickey)

**Problem**: Cannot SSH with key

**Solution**:
```bash
# Check SSH key permissions
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub

# Verify key is added
ssh-add -l

# Add key to agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Copy public key to server
ssh-copy-id user@server

# Debug connection
ssh -v user@server
```

### UFW Locks Me Out

**Problem**: Enabled UFW and lost SSH access

**Solution**:
```bash
# ALWAYS allow SSH before enabling UFW
sudo ufw allow 22/tcp
sudo ufw enable

# If locked out, access via console/physical access
# Then:
sudo ufw allow 22/tcp
sudo ufw reload

# Check rules
sudo ufw status numbered
```

### fail2ban Bans Myself

**Problem**: Got banned by fail2ban

**Solution**:
```bash
# Check ban status
sudo fail2ban-client status sshd

# Unban IP
sudo fail2ban-client set sshd unbanip <your-ip>

# Whitelist your IP in /etc/fail2ban/jail.local
[DEFAULT]
ignoreip = 127.0.0.1/8 ::1 <your-ip>

# Restart fail2ban
sudo systemctl restart fail2ban
```

## 💻 Terminal & Shell Issues

### Starship Prompt Not Showing

**Problem**: Starship prompt doesn't appear

**Solution**:
```bash
# Ensure starship is installed
starship --version

# Check if init is in shell config
# For Zsh (~/.zshrc)
eval "$(starship init zsh)"

# For Bash (~/.bashrc)
eval "$(starship init bash)"

# Reload shell
source ~/.zshrc  # or ~/.bashrc
```

### Oh My Zsh Plugins Not Working

**Problem**: Zsh plugins don't load

**Solution**:
```bash
# Check if Oh My Zsh is installed
ls -la ~/.oh-my-zsh

# Install Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Enable plugins in ~/.zshrc
plugins=(git docker kubectl helm terraform ansible)

# Reload
source ~/.zshrc
```

### Icons Not Showing (Nerd Fonts)

**Problem**: Terminal shows boxes/squares instead of icons

**Solution**:
```bash
# Install Nerd Fonts
# macOS
brew tap homebrew/cask-fonts
brew install font-hack-nerd-font

# Linux
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
curl -fLo "Hack Regular Nerd Font Complete.ttf" \
  https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/Hack/Regular/complete/Hack%20Regular%20Nerd%20Font%20Complete.ttf
fc-cache -fv

# Configure terminal to use Nerd Font
# Terminal → Preferences → Font → "Hack Nerd Font"
```

### fzf Not Working

**Problem**: `fzf: command not found`

**Solution**:
```bash
# Install fzf
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install

# Or via package manager
brew install fzf  # macOS
sudo apt install fzf  # Ubuntu

# Add to shell config
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh  # Zsh
[ -f ~/.fzf.bash ] && source ~/.fzf.bash  # Bash
```

## 🌐 Network Issues

### Cannot Reach Internet from Container

**Problem**: Docker containers can't access internet

**Solution**:
```bash
# Check DNS
docker run --rm alpine ping -c 4 google.com

# Fix DNS in /etc/docker/daemon.json
{
  "dns": ["8.8.8.8", "8.8.4.4"]
}

# Restart Docker
sudo systemctl restart docker

# Check iptables rules
sudo iptables -L -n
```

### Proxy Issues

**Problem**: Cannot download packages behind proxy

**Solution**:
```bash
# Set environment variables
export http_proxy="http://proxy.example.com:8080"
export https_proxy="http://proxy.example.com:8080"
export no_proxy="localhost,127.0.0.1"

# For Docker
# Create /etc/systemd/system/docker.service.d/http-proxy.conf
[Service]
Environment="HTTP_PROXY=http://proxy.example.com:8080"
Environment="HTTPS_PROXY=http://proxy.example.com:8080"
Environment="NO_PROXY=localhost,127.0.0.1"

sudo systemctl daemon-reload
sudo systemctl restart docker

# For apt
echo 'Acquire::http::Proxy "http://proxy.example.com:8080";' | \
  sudo tee /etc/apt/apt.conf.d/proxy.conf
```

### Port Forwarding Not Working

**Problem**: `kubectl port-forward` fails

**Solution**:
```bash
# Check if pod is running
kubectl get pods

# Try with specific address
kubectl port-forward pod/<pod-name> 8080:80 --address 0.0.0.0

# Check for port conflicts
sudo lsof -i :8080

# Check firewall
sudo ufw status
sudo ufw allow 8080/tcp
```

## 🔍 General Tips

### Check Logs

```bash
# System logs
sudo journalctl -xe
sudo tail -f /var/log/syslog

# Docker logs
docker logs <container-name>
docker-compose logs -f

# Kubernetes logs
kubectl logs <pod-name>
kubectl logs -f <pod-name> --previous  # previous container

# Service logs
sudo systemctl status <service-name>
sudo journalctl -u <service-name> -f
```

### Verify Installation

```bash
# Check if tools are installed
command -v docker
command -v kubectl
command -v terraform

# Check versions
docker --version
kubectl version --client
terraform version

# Check PATH
echo $PATH

# Find executable location
which docker
type docker
```

### Clean Up and Retry

```bash
# Remove and reinstall
./scripts/uninstall-docker.sh
./scripts/install-docker.sh

# Clear caches
sudo apt clean
sudo yum clean all

# Remove broken packages (Ubuntu/Debian)
sudo apt --fix-broken install
sudo dpkg --configure -a
```

### Performance Issues

```bash
# Check system resources
free -h
df -h
top

# Docker resource usage
docker stats

# Clean up Docker
docker system prune -a
docker volume prune

# Check disk space
du -sh /var/lib/docker
ncdu /var/lib/docker
```

## 📞 Getting Help

If you're still stuck:

1. **Check GitHub Issues**: Search existing issues in the repository
2. **Enable Debug Mode**: Run scripts with `-x` flag:
   ```bash
   bash -x install.sh
   ```
3. **Collect Information**:
   ```bash
   # System info
   uname -a
   cat /etc/os-release
   
   # Docker info
   docker version
   docker info
   
   # Kubernetes info
   kubectl version
   kubectl cluster-info dump
   ```
4. **Create an Issue**: Include error messages, logs, and system info

## 🐛 Debugging Commands

```bash
# Test network connectivity
ping -c 4 8.8.8.8
curl -I https://google.com

# Check DNS resolution
nslookup google.com
dig google.com

# Check processes
ps aux | grep docker
pgrep -fl kubectl

# Check listening ports
sudo ss -tulpn
sudo netstat -tulpn

# Check disk I/O
iostat
iotop

# Check file limits
ulimit -a
```

---

**Still having issues? Open an issue on GitHub with detailed logs and system information!**
