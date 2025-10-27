# 📁 Project Structure

This document outlines the complete structure of the DevOps Workspace Setup project.

## Directory Tree

```
devops-workspace-setup/
├── README.md                          # Main project documentation
├── LICENSE                             # MIT License
├── Makefile                            # Convenient make commands
├── .gitignore                          # Git ignore rules
├── install.sh                          # Main installation script (Linux/macOS/WSL)
├── install.ps1                         # PowerShell installation script (Windows)
├── PROJECT_STRUCTURE.md                # This file
│
├── docs/                               # Documentation
│   ├── TOOLS.md                        # Complete tools list with descriptions
│   ├── SECURITY.md                     # Security hardening guide
│   ├── ALIASES.md                      # All DevOps aliases
│   └── TROUBLESHOOTING.md              # Common issues and solutions
│
├── scripts/                            # Installation & setup scripts
│   ├── setup-terminal.sh               # Terminal beautification (Starship, Zsh, Tmux)
│   ├── setup-security.sh               # Security hardening automation
│   ├── setup-devops-tools.sh           # General DevOps tools installer
│   ├── setup-modern-cli.sh             # Modern CLI tools (eza, bat, fzf, etc.)
│   │
│   ├── install-docker.sh               # Docker installation
│   ├── uninstall-docker.sh             # Docker removal
│   ├── install-docker-compose.sh       # Docker Compose installation
│   ├── uninstall-docker-compose.sh     # Docker Compose removal
│   │
│   ├── install-kubernetes.sh           # Kubernetes (kubectl, kubeadm, kubelet)
│   ├── uninstall-kubernetes.sh         # Kubernetes removal
│   ├── install-kubeadm.sh              # Kubeadm specific installation
│   ├── uninstall-kubeadm.sh            # Kubeadm removal
│   │
│   ├── install-minikube.sh             # Minikube installation
│   ├── uninstall-minikube.sh           # Minikube removal
│   │
│   ├── install-helm.sh                 # Helm installation
│   ├── uninstall-helm.sh               # Helm removal
│   │
│   ├── install-jenkins.sh              # Jenkins installation
│   ├── uninstall-jenkins.sh            # Jenkins removal
│   │
│   ├── install-terraform.sh            # Terraform installation
│   ├── uninstall-terraform.sh          # Terraform removal
│   │
│   ├── install-ansible.sh              # Ansible installation
│   ├── uninstall-ansible.sh            # Ansible removal
│   │
│   ├── install-all.sh                  # Install all tools at once
│   └── uninstall-all.sh                # Uninstall all tools
│
├── generators/                         # Configuration file generators
│   ├── generate-dockerfile.sh          # Interactive Dockerfile generator
│   ├── generate-nginx.conf.sh          # Nginx config generator
│   ├── generate-docker-compose.sh      # Docker Compose file generator
│   ├── generate-k8s-manifest.sh        # Kubernetes YAML generator
│   ├── generate-helm-chart.sh          # Helm chart scaffolder
│   ├── generate-ci-pipeline.sh         # CI/CD pipeline generator
│   └── generate-terraform.sh           # Terraform template generator
│
├── templates/                          # Configuration templates
│   ├── dockerfiles/                    # Dockerfile templates
│   │   ├── node.Dockerfile             # Node.js Dockerfile
│   │   ├── python.Dockerfile           # Python Dockerfile
│   │   ├── go.Dockerfile               # Go Dockerfile
│   │   ├── java.Dockerfile             # Java Dockerfile
│   │   ├── php.Dockerfile              # PHP Dockerfile
│   │   ├── ruby.Dockerfile             # Ruby Dockerfile
│   │   ├── rust.Dockerfile             # Rust Dockerfile
│   │   └── dotnet.Dockerfile           # .NET Dockerfile
│   │
│   ├── nginx/                          # Nginx configuration templates
│   │   ├── reverse-proxy.conf          # Reverse proxy config
│   │   ├── ssl-config.conf             # SSL/TLS configuration
│   │   ├── security-headers.conf       # Security headers
│   │   └── caching.conf                # Caching configuration
│   │
│   ├── docker-compose/                 # Docker Compose templates
│   │   ├── lamp-stack.yml              # LAMP stack
│   │   ├── mean-stack.yml              # MEAN stack
│   │   ├── microservices.yml           # Microservices architecture
│   │   ├── monitoring-stack.yml        # Prometheus + Grafana
│   │   └── elk-stack.yml               # Elasticsearch + Logstash + Kibana
│   │
│   ├── kubernetes/                     # Kubernetes manifest templates
│   │   ├── deployment.yaml             # Deployment template
│   │   ├── service.yaml                # Service template
│   │   ├── ingress.yaml                # Ingress template
│   │   ├── configmap.yaml              # ConfigMap template
│   │   ├── secret.yaml                 # Secret template
│   │   ├── pvc.yaml                    # PersistentVolumeClaim template
│   │   └── statefulset.yaml            # StatefulSet template
│   │
│   ├── helm/                           # Helm chart templates
│   │   ├── Chart.yaml                  # Chart metadata
│   │   ├── values.yaml                 # Default values
│   │   └── templates/                  # Kubernetes resource templates
│   │       ├── deployment.yaml
│   │       ├── service.yaml
│   │       └── ingress.yaml
│   │
│   ├── ci-cd/                          # CI/CD pipeline templates
│   │   ├── github-actions.yml          # GitHub Actions workflow
│   │   ├── gitlab-ci.yml               # GitLab CI configuration
│   │   ├── jenkins.groovy              # Jenkinsfile
│   │   └── circleci.yml                # CircleCI configuration
│   │
│   └── terraform/                      # Terraform templates
│       ├── aws/                        # AWS infrastructure templates
│       │   ├── vpc.tf
│       │   ├── ec2.tf
│       │   └── eks.tf
│       ├── azure/                      # Azure infrastructure templates
│       │   ├── resource-group.tf
│       │   ├── vm.tf
│       │   └── aks.tf
│       └── gcp/                        # GCP infrastructure templates
│           ├── compute.tf
│           ├── gke.tf
│           └── storage.tf
│
└── config/                             # Configuration files
    ├── aliases.sh                      # Bash/Zsh aliases
    ├── aliases.ps1                     # PowerShell aliases
    ├── .zshrc                          # Zsh configuration
    ├── .bashrc                         # Bash configuration
    ├── starship.toml                   # Starship prompt configuration
    ├── tmux.conf                       # Tmux configuration
    ├── alacritty.yml                   # Alacritty terminal config
    └── nvim/                           # Neovim configuration
        ├── init.lua                    # Neovim init file
        └── plugins.lua                 # Plugin configuration
```

## File Purposes

### Root Files
- **install.sh**: Main entry point for Linux/macOS/WSL installations
- **install.ps1**: Windows PowerShell installation script
- **Makefile**: Convenient commands (make install, make test, etc.)
- **README.md**: Project overview, features, and usage guide
- **LICENSE**: MIT License
- **.gitignore**: Files to ignore in git

### Documentation (docs/)
- **TOOLS.md**: Complete list of 100+ DevOps tools with descriptions
- **SECURITY.md**: Security hardening guide (SSH, firewall, fail2ban, etc.)
- **ALIASES.md**: 200+ productive aliases for Docker, K8s, Git, and more
- **TROUBLESHOOTING.md**: Solutions for common installation and runtime issues

### Installation Scripts (scripts/)

#### Setup Scripts
- **setup-terminal.sh**: Install Starship, Zsh/Fish, Oh My Zsh, Tmux
- **setup-security.sh**: Configure SSH hardening, UFW, fail2ban, GPG
- **setup-modern-cli.sh**: Install eza, bat, fzf, zoxide, ripgrep, fd, delta, dust, duf, etc.
- **setup-devops-tools.sh**: General DevOps tools installation orchestrator

#### Individual Tool Install/Uninstall Scripts
Each major tool has paired install/uninstall scripts:
- Docker & Docker Compose
- Kubernetes (kubectl, kubeadm, kubelet)
- Minikube
- Helm
- Terraform
- Ansible
- Jenkins

#### Master Scripts
- **install-all.sh**: Install all tools sequentially
- **uninstall-all.sh**: Remove all installed tools

### Generators (generators/)
Interactive scripts that generate production-ready configuration files:

- **generate-dockerfile.sh**: Creates Dockerfiles for various stacks (Node, Python, Go, Java, etc.)
- **generate-nginx.conf.sh**: Generates production-grade Nginx configurations
- **generate-docker-compose.sh**: Creates Docker Compose files for different architectures
- **generate-k8s-manifest.sh**: Generates complete Kubernetes manifests
- **generate-helm-chart.sh**: Scaffolds Helm charts with best practices
- **generate-ci-pipeline.sh**: Creates CI/CD pipeline configurations
- **generate-terraform.sh**: Generates Terraform IaC templates

### Templates (templates/)
Pre-configured templates used by generators:

#### Dockerfiles
- Production-ready multi-stage builds
- Security best practices (non-root users, minimal layers)
- Health checks and proper signal handling

#### Nginx Configurations
- Reverse proxy setups
- SSL/TLS with modern ciphers
- Security headers (HSTS, CSP, etc.)
- Caching strategies

#### Docker Compose
- LAMP/LEMP/MEAN/MERN stacks
- Microservices architectures
- Monitoring stacks (Prometheus, Grafana, AlertManager)
- ELK stack for logging

#### Kubernetes Manifests
- Deployments with proper resource limits
- Services (ClusterIP, NodePort, LoadBalancer)
- Ingress with TLS
- ConfigMaps and Secrets
- StatefulSets for stateful applications

#### Helm Charts
- Complete chart structure
- Values for multi-environment deployments
- RBAC configurations
- NOTES.txt for post-install instructions

#### CI/CD Pipelines
- GitHub Actions workflows
- GitLab CI/CD configurations
- Jenkins pipelines (Groovy)
- CircleCI configurations

#### Terraform
- AWS: VPC, EC2, EKS, RDS, S3
- Azure: Resource Groups, VMs, AKS
- GCP: Compute Engine, GKE, Cloud Storage

### Configuration Files (config/)

#### Shell Configurations
- **.zshrc**: Zsh configuration with Oh My Zsh, plugins, themes
- **.bashrc**: Bash configuration with helpful settings
- **aliases.sh**: 200+ DevOps aliases (Docker, K8s, Git, Terraform, etc.)
- **aliases.ps1**: PowerShell aliases for Windows

#### Terminal Tools
- **starship.toml**: Beautiful, fast cross-shell prompt configuration
- **tmux.conf**: Tmux configuration with sensible defaults and key bindings
- **alacritty.yml**: GPU-accelerated terminal emulator configuration

#### Editor
- **nvim/init.lua**: Neovim configuration with LazyVim/NvChad
- **nvim/plugins.lua**: Plugin management and configuration

## Usage Workflow

### 1. Installation
```bash
# Clone repository
git clone <repo-url>
cd devops-workspace-setup

# Run main installer
chmod +x install.sh
./install.sh

# Or use interactive mode
./install.sh --interactive

# Or install specific tools
make install-docker
make install-k8s
```

### 2. Use Generators
```bash
# Generate Dockerfile
./generators/generate-dockerfile.sh

# Generate Kubernetes manifests
./generators/generate-k8s-manifest.sh

# Generate Docker Compose file
./generators/generate-docker-compose.sh
```

### 3. Load Configurations
```bash
# Add to your ~/.zshrc or ~/.bashrc
source ~/devops-workspace-setup/config/aliases.sh

# Copy Neovim config
cp -r config/nvim ~/.config/

# Copy Starship config
cp config/starship.toml ~/.config/
```

## Development

To add new tools or generators:

1. **New Tool Installation**: Create `scripts/install-<tool>.sh` and `scripts/uninstall-<tool>.sh`
2. **New Generator**: Create `generators/generate-<config>.sh`
3. **New Templates**: Add to `templates/<category>/`
4. **Update Documentation**: Add to `docs/TOOLS.md` and README.md

## Next Steps

After initial setup:
1. Run `make test` to verify installations
2. Read `docs/SECURITY.md` for security hardening
3. Check `docs/ALIASES.md` for productivity shortcuts
4. Use generators to create your project configurations
5. Refer to `docs/TROUBLESHOOTING.md` if you encounter issues

---

**Note**: This project is designed to be modular. You can use individual scripts and generators without running the full installation.
