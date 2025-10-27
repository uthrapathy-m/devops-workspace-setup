# 🚀 DevOps Workspace Setup

A comprehensive, automated setup for creating the ultimate DevOps workspace with modern CLI tools, security hardening, productive aliases, and configuration file generators.

## ✨ Features

### 🛠️ Modern CLI Tools
- **Terminal Enhancement**: Starship prompt, Tmux, Zsh/Fish with Oh My Zsh
- **Rust-based Tools**: `eza`, `bat`, `fzf`, `zoxide`, `ripgrep`, `fd`, `delta`, `dust`, `duf`, `procs`, `bottom`
- **Container Tools**: `lazydocker`, `dive`, `ctop`, `k9s`, `kubectx`, `stern`
- **Productivity**: `tldr`, `httpie`, `jq`, `yq`, `glow`, `lnav`

### 🐳 DevOps Tools with Install/Uninstall Scripts
- Docker & Docker Compose
- Kubernetes (kubectl, kubeadm, kubelet)
- Minikube & Kind
- Helm & Helmfile
- Terraform & Terragrunt
- Ansible
- Jenkins
- Cloud CLIs (AWS, Azure, GCP)

### ⚡ Productive DevOps Aliases
- **Docker**: Quick container management, image operations, compose shortcuts
- **Kubernetes**: Resource management, pod operations, context switching
- **Git**: Streamlined workflows, branch management, log viewing
- **System**: Process monitoring, network diagnostics, file operations

### 🎨 Configuration File Generators
Generate production-ready configuration files with best practices:
- **Dockerfiles**: Node.js, Python, Go, Java, PHP, Ruby, Rust, .NET
- **Nginx Configs**: Reverse proxy, SSL, security headers, caching
- **Docker Compose**: LAMP, MEAN, MERN, microservices, monitoring stacks
- **Kubernetes Manifests**: Deployments, Services, Ingress, StatefulSets
- **Helm Charts**: Complete chart scaffolding with values
- **CI/CD Pipelines**: GitHub Actions, GitLab CI, Jenkins, CircleCI
- **Terraform Templates**: AWS, Azure, GCP infrastructure

### 🔒 Security Hardening
- SSH hardening configuration
- Firewall setup (ufw/iptables)
- fail2ban configuration
- GPG key setup
- Security scanning tools (trivy, snyk, checkov)

## 📦 Installation

### Linux / WSL / macOS
```bash
git clone https://github.com/yourusername/devops-workspace-setup.git
cd devops-workspace-setup
chmod +x install.sh
./install.sh
```

### Windows (PowerShell)
```powershell
git clone https://github.com/yourusername/devops-workspace-setup.git
cd devops-workspace-setup
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\install.ps1
```

### Quick Install with Makefile
```bash
make install          # Install everything
make install-tools    # Install CLI tools only
make install-docker   # Install Docker only
make install-k8s      # Install Kubernetes tools only
make uninstall        # Uninstall all tools
```

## 🎯 Individual Tool Installation

Each major tool has dedicated install/uninstall scripts:

```bash
# Docker
./scripts/install-docker.sh
./scripts/uninstall-docker.sh

# Kubernetes
./scripts/install-kubernetes.sh
./scripts/uninstall-kubernetes.sh

# Minikube
./scripts/install-minikube.sh
./scripts/uninstall-minikube.sh

# Helm
./scripts/install-helm.sh
./scripts/uninstall-helm.sh

# Terraform
./scripts/install-terraform.sh
./scripts/uninstall-terraform.sh

# Jenkins
./scripts/install-jenkins.sh
./scripts/uninstall-jenkins.sh

# Install all at once
./scripts/install-all.sh
```

## 🎨 Using Generators

### Generate a Dockerfile
```bash
./generators/generate-dockerfile.sh
# Interactive prompts will guide you through:
# - Language/Framework selection
# - Base image choice
# - Multi-stage build options
# - Security best practices
```

### Generate Nginx Configuration
```bash
./generators/generate-nginx.conf.sh
# Creates production-grade configs with:
# - SSL/TLS settings
# - Security headers
# - Caching rules
# - Rate limiting
```

### Generate Docker Compose
```bash
./generators/generate-docker-compose.sh
# Choose from templates:
# - LAMP/LEMP stack
# - MEAN/MERN stack
# - Microservices architecture
# - Monitoring stack (Prometheus + Grafana)
# - ELK stack
```

### Generate Kubernetes Manifests
```bash
./generators/generate-k8s-manifest.sh
# Creates complete K8s resources:
# - Deployments with health checks
# - Services (ClusterIP/NodePort/LoadBalancer)
# - Ingress with TLS
# - ConfigMaps and Secrets
```

### Generate Helm Chart
```bash
./generators/generate-helm-chart.sh
# Scaffolds a complete Helm chart with:
# - Best practice templates
# - Multi-environment values
# - RBAC configurations
```

### Generate CI/CD Pipeline
```bash
./generators/generate-ci-pipeline.sh
# Supports:
# - GitHub Actions
# - GitLab CI/CD
# - Jenkins Pipeline
# - CircleCI
```

### Generate Terraform Templates
```bash
./generators/generate-terraform.sh
# Creates IaC templates for:
# - AWS (VPC, EC2, EKS, RDS)
# - Azure (Resource Groups, AKS, VMs)
# - GCP (GCE, GKE, Cloud Storage)
```

## 📚 Documentation

- [**TOOLS.md**](docs/TOOLS.md) - Complete list of all tools with descriptions
- [**SECURITY.md**](docs/SECURITY.md) - Security hardening guide
- [**ALIASES.md**](docs/ALIASES.md) - All productive DevOps aliases
- [**TROUBLESHOOTING.md**](docs/TROUBLESHOOTING.md) - Common issues and fixes

## 🎨 Configuration

After installation, your shell will be configured with:
- **Starship prompt** - Beautiful, fast, cross-shell prompt
- **DevOps aliases** - Hundreds of time-saving shortcuts
- **Modern CLI tools** - Replacing legacy commands with better alternatives
- **Neovim** - Pre-configured with LazyVim/NvChad
- **Tmux** - Terminal multiplexer with sensible defaults

Configuration files are located in the `config/` directory and can be customized.

## 🔄 Updating

```bash
git pull origin main
./install.sh --update
```

## 🗑️ Uninstallation

```bash
# Uninstall specific tool
./scripts/uninstall-docker.sh

# Uninstall all tools
./scripts/uninstall-all.sh

# Or using Makefile
make uninstall
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by [Omakub](https://omakub.org/) for Ubuntu setup
- Modern CLI tools from the Rust ecosystem
- DevOps community best practices

## 🌟 Star History

If you find this project helpful, please consider giving it a star ⭐

---

**Made with ❤️ for DevOps Engineers**
