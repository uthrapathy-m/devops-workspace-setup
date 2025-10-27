# 🛠️ Complete DevOps Tools List

This document provides a comprehensive list of all tools included in this workspace setup.

## 📟 Terminal & Shell Enhancement

| Tool | Description | Why Use It |
|------|-------------|------------|
| **Zsh** | Z shell with advanced features | Better scripting, auto-completion, themes |
| **Oh My Zsh** | Zsh configuration framework | 300+ plugins, 140+ themes |
| **Fish** | User-friendly shell | Syntax highlighting, auto-suggestions out of box |
| **Starship** | Cross-shell prompt | Fast, customizable, shows git status, versions |
| **Tmux** | Terminal multiplexer | Multiple sessions, split panes, persistent sessions |
| **Alacritty** | GPU-accelerated terminal | Fastest terminal emulator available |
| **WezTerm** | GPU-accelerated terminal | Rich features, Lua configuration |

## 🦀 Modern CLI Tools (Rust-based)

| Tool | Replaces | Description |
|------|----------|-------------|
| **eza** | `ls` | Modern ls with git integration, icons, colors |
| **bat** | `cat` | Syntax highlighting, git integration, line numbers |
| **fzf** | - | Fuzzy finder for files, commands, history |
| **zoxide** | `cd` | Smarter cd that learns your habits |
| **ripgrep (rg)** | `grep` | 10x faster, respects .gitignore |
| **fd** | `find` | Simpler syntax, faster, colorized output |
| **delta** | `diff` | Beautiful git diffs with syntax highlighting |
| **dust** | `du` | Intuitive disk usage with tree view |
| **duf** | `df` | Pretty disk usage/free utility |
| **procs** | `ps` | Modern process viewer with tree and search |
| **bottom (btm)** | `htop` | Graphical system monitor with CPU, RAM, network |
| **sd** | `sed` | Simpler find & replace syntax |
| **hyperfine** | `time` | Command-line benchmarking tool |
| **tokei** | `cloc` | Code statistics (lines, languages) |
| **grex** | - | Generate regex from examples |

## 🐳 Container Tools

| Tool | Category | Description |
|------|----------|-------------|
| **Docker** | Container Runtime | Industry-standard containerization |
| **Docker Compose** | Orchestration | Multi-container application management |
| **Podman** | Container Runtime | Daemonless Docker alternative |
| **lazydocker** | TUI | Terminal UI for Docker management |
| **dive** | Image Analysis | Explore Docker image layers and optimize size |
| **ctop** | Monitoring | Top-like interface for container metrics |
| **docker-slim** | Optimization | Minify and secure container images |

## ☸️ Kubernetes Tools

| Tool | Category | Description |
|------|----------|-------------|
| **kubectl** | CLI | Official Kubernetes command-line tool |
| **kubeadm** | Cluster Setup | Bootstrap Kubernetes clusters |
| **kubelet** | Node Agent | Primary node agent in Kubernetes |
| **Minikube** | Local K8s | Run Kubernetes locally |
| **Kind** | Local K8s | Kubernetes in Docker |
| **K3s/K3d** | Lightweight K8s | Minimal Kubernetes distribution |
| **Helm** | Package Manager | Kubernetes application package manager |
| **Helmfile** | Helm Wrapper | Declarative spec for deploying Helm charts |
| **Kustomize** | Configuration | Template-free Kubernetes configuration |
| **k9s** | TUI | Terminal UI for Kubernetes management |
| **kubectx** | Context Switcher | Fast context switching |
| **kubens** | Namespace Switcher | Fast namespace switching |
| **stern** | Log Viewer | Multi-pod log tailing |
| **kubetail** | Log Viewer | Tail logs from multiple pods |
| **Lens** | IDE | Kubernetes IDE (GUI) |

## 🏗️ Infrastructure as Code

| Tool | Category | Description |
|------|----------|-------------|
| **Terraform** | IaC | Infrastructure provisioning and management |
| **Terragrunt** | Terraform Wrapper | DRY Terraform configurations |
| **Ansible** | Configuration Mgmt | Agentless automation tool |
| **Pulumi** | IaC | Infrastructure as code using real languages |
| **CloudFormation** | AWS IaC | AWS native infrastructure as code |
| **Packer** | Image Builder | Automated machine image creation |
| **Vagrant** | VM Manager | Development environment automation |

## 🔄 CI/CD Tools

| Tool | Description |
|------|-------------|
| **Jenkins** | Open-source automation server |
| **GitLab Runner** | GitLab CI/CD job executor |
| **GitHub CLI (gh)** | GitHub from command line |
| **GitLab CLI (glab)** | GitLab from command line |
| **ArgoCD CLI** | GitOps continuous delivery |
| **Flux CLI** | GitOps toolkit for Kubernetes |
| **Tekton CLI** | Cloud-native CI/CD pipelines |
| **CircleCI CLI** | Local CircleCI pipeline testing |

## ☁️ Cloud Provider CLIs

| Tool | Provider | Description |
|------|----------|-------------|
| **aws-cli** | AWS | Amazon Web Services CLI |
| **az** | Azure | Microsoft Azure CLI |
| **gcloud** | GCP | Google Cloud Platform CLI |
| **doctl** | DigitalOcean | DigitalOcean CLI |
| **linode-cli** | Linode | Linode CLI |
| **ibmcloud** | IBM Cloud | IBM Cloud CLI |
| **oci** | Oracle Cloud | Oracle Cloud Infrastructure CLI |

## 🔢 Version Managers

| Tool | Manages | Description |
|------|---------|-------------|
| **asdf** | Multiple languages | Universal version manager |
| **mise** | Multiple languages | Faster asdf alternative |
| **nvm** | Node.js | Node.js version manager |
| **pyenv** | Python | Python version manager |
| **rbenv** | Ruby | Ruby version manager |
| **gvm** | Go | Go version manager |
| **jenv** | Java | Java version manager |
| **tfenv** | Terraform | Terraform version manager |

## 💻 Development Tools

| Tool | Category | Description |
|------|----------|-------------|
| **Neovim** | Editor | Hyperextensible Vim-based text editor |
| **LazyVim** | Neovim Config | Neovim IDE distribution |
| **NvChad** | Neovim Config | Blazing fast Neovim config |
| **Git** | VCS | Version control system |
| **Git LFS** | Git Extension | Large file storage for Git |
| **lazygit** | Git TUI | Simple terminal UI for git |
| **tig** | Git Browser | Text-mode interface for git |
| **gh-dash** | GitHub TUI | GitHub dashboard in terminal |
| **pre-commit** | Git Hooks | Git hook framework |

## 📊 Monitoring & Observability

| Tool | Category | Description |
|------|----------|-------------|
| **Prometheus** | Metrics | Time-series database and monitoring |
| **Grafana** | Visualization | Analytics and monitoring platform |
| **htop** | System Monitor | Interactive process viewer |
| **btop** | System Monitor | Resource monitor with beautiful UI |
| **glances** | System Monitor | Cross-platform monitoring tool |
| **ncdu** | Disk Usage | NCurses disk usage analyzer |
| **iotop** | I/O Monitor | Monitor disk I/O by process |
| **nethogs** | Network Monitor | Monitor network traffic per process |
| **nmap** | Network Scanner | Network discovery and security auditing |
| **speedtest-cli** | Network Test | Command-line speed test |
| **neofetch** | System Info | Display system information |
| **fastfetch** | System Info | Faster neofetch alternative |
| **atop** | Performance | Advanced system & process monitor |

## 🌐 API & Network Tools

| Tool | Category | Description |
|------|----------|-------------|
| **curl** | HTTP Client | Transfer data with URLs |
| **httpie** | HTTP Client | User-friendly curl alternative |
| **wget** | Downloader | Network downloader |
| **telnet** | Network | Network protocol client |
| **netcat (nc)** | Network | TCP/UDP connections and listening |
| **dig** | DNS | DNS lookup utility |
| **nslookup** | DNS | Query DNS servers |
| **traceroute** | Network | Trace packet route to host |
| **tcpdump** | Packet Capture | Network packet analyzer |
| **tshark** | Packet Capture | Wireshark CLI |
| **jq** | JSON | Command-line JSON processor |
| **yq** | YAML | Command-line YAML processor |
| **xq** | XML | Command-line XML processor |
| **newman** | API Testing | Postman CLI for automated API testing |
| **grpcurl** | gRPC | cURL for gRPC services |

## 🔒 Security & Secrets

| Tool | Category | Description |
|------|----------|-------------|
| **fail2ban** | Security | Ban IPs with failed authentication |
| **ufw** | Firewall | Uncomplicated firewall |
| **iptables** | Firewall | Linux kernel firewall |
| **OpenSSH** | Remote Access | Secure shell access |
| **GPG/GnuPG** | Encryption | GNU Privacy Guard |
| **1Password CLI** | Secrets | 1Password command-line tool |
| **Bitwarden CLI** | Secrets | Bitwarden password manager CLI |
| **Vault** | Secrets | HashiCorp secrets management |
| **SOPS** | Secrets | Encrypted secrets in git |
| **age** | Encryption | Simple file encryption tool |
| **ssh-audit** | Security Audit | SSH server & client auditing |
| **trivy** | Vulnerability | Container and IaC security scanner |
| **snyk** | Vulnerability | Security scanner for dependencies |
| **checkov** | IaC Security | Static code analysis for IaC |

## 🗄️ Database CLIs

| Tool | Database | Description |
|------|----------|-------------|
| **mysql-client** | MySQL | MySQL command-line client |
| **psql** | PostgreSQL | PostgreSQL interactive terminal |
| **redis-cli** | Redis | Redis command-line interface |
| **mongosh** | MongoDB | MongoDB shell |
| **sqlite3** | SQLite | SQLite command-line tool |
| **usql** | Universal | Universal SQL CLI |
| **pgcli** | PostgreSQL | Postgres CLI with auto-completion |
| **mycli** | MySQL | MySQL CLI with auto-completion |

## 📝 Text Processing

| Tool | Description |
|------|-------------|
| **vim/neovim** | Modal text editor |
| **sed** | Stream editor for filtering/transforming |
| **awk** | Pattern scanning and processing |
| **grep/ripgrep** | Search text using patterns |
| **cut** | Remove sections from lines |
| **paste** | Merge lines of files |
| **jq/yq** | JSON/YAML processors |
| **xmllint** | XML parser and validator |
| **pandoc** | Universal document converter |

## 🚀 Productivity Tools

| Tool | Category | Description |
|------|----------|-------------|
| **tldr** | Documentation | Simplified man pages with examples |
| **cheat.sh** | Cheat Sheets | Community-driven cheat sheets |
| **thefuck** | Command Corrector | Magnificent app that corrects your commands |
| **tmux** | Multiplexer | Terminal multiplexer |
| **screen** | Multiplexer | Terminal multiplexer (older) |
| **ranger** | File Manager | Vim-like file manager |
| **nnn** | File Manager | Fast file browser |
| **mc** | File Manager | Midnight Commander (Norton Commander clone) |
| **glow** | Markdown | Render markdown in terminal |
| **slides** | Presentations | Terminal-based presentation tool |

## 📋 Logging & Analysis

| Tool | Description |
|------|-------------|
| **lnav** | Log file navigator with search and filtering |
| **logcli** | Grafana Loki CLI for log queries |
| **stern** | Multi-pod Kubernetes log tailing |
| **tail** | Output last part of files |
| **multitail** | Monitor multiple log files |
| **grep/ag/rg** | Search through log files |

## 🎨 Additional Utilities

| Tool | Description |
|------|-------------|
| **tree** | Display directory tree structure |
| **watch** | Execute program periodically |
| **entr** | Run commands when files change |
| **parallel** | Execute jobs in parallel |
| **rsync** | Fast incremental file transfer |
| **scp** | Secure copy over SSH |
| **sftp** | Secure FTP |
| **zip/unzip** | Compression utilities |
| **tar** | Archive utility |
| **7z** | 7-Zip compression |

---

## Installation Status

After running the installation script, you can verify installed tools:

```bash
# Check if tool is installed
which docker
which kubectl
which terraform

# Check version
docker --version
kubectl version --client
terraform version
```

## Quick Reference

### Most Used DevOps Commands

```bash
# Docker
docker ps                    # List running containers
docker images               # List images
docker-compose up -d        # Start services in background

# Kubernetes
kubectl get pods            # List pods
kubectl logs <pod>          # View pod logs
kubectl describe pod <pod>  # Detailed pod info

# Git
git status                  # Check status
git log --oneline           # Compact log view
git diff                    # Show changes

# System
htop                        # System monitor
df -h                       # Disk usage
free -h                     # Memory usage
```

For complete alias list, see [ALIASES.md](ALIASES.md)
