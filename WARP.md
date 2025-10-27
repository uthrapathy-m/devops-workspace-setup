# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Project Overview

DevOps Workspace Setup is a comprehensive automation toolkit for creating production-ready DevOps environments. The project consists of installation scripts, configuration generators, and templates for common DevOps tools and workflows.

**Current Status**: Early stage - documentation complete, implementation in progress. Only Docker installation and modern CLI setup scripts are implemented.

## Commands

### Build & Test
```bash
# Test all installed tools
make test

# Verify specific installations
command -v docker && docker --version
command -v kubectl && kubectl version --client
command -v terraform && terraform version
```

### Installation Commands
```bash
# Main installer (interactive menu available)
./install.sh                    # Basic installation
./install.sh --interactive      # Interactive menu
./install.sh --update          # Update tools

# Install specific components
make install-tools              # Modern CLI tools only
make install-docker             # Docker + Docker Compose
make install-k8s                # Kubernetes tools (kubectl, helm, minikube)
make install-terraform          # Terraform
make install-ansible            # Ansible
make install-jenkins            # Jenkins

# Install everything
make install

# Uninstall
make uninstall                  # Remove all tools
./scripts/uninstall-<tool>.sh  # Remove specific tool
```

### Development Commands
```bash
# Make scripts executable
chmod +x scripts/*.sh generators/*.sh

# Test script in isolated environment (Docker)
docker run -it --rm -v $(pwd):/workspace ubuntu:22.04 bash
cd /workspace && ./scripts/install-<tool>.sh

# Lint bash scripts
shellcheck scripts/*.sh generators/*.sh

# Clean temporary files
make clean
```

### Generator Usage
```bash
# Configuration generators (interactive)
./generators/generate-dockerfile.sh       # Create Dockerfiles
./generators/generate-nginx.conf.sh       # Nginx configurations
./generators/generate-docker-compose.sh   # Docker Compose files
./generators/generate-k8s-manifest.sh     # Kubernetes manifests
./generators/generate-helm-chart.sh       # Helm charts
./generators/generate-ci-pipeline.sh      # CI/CD pipelines
./generators/generate-terraform.sh        # Terraform templates
```

## Architecture

### Directory Structure
- **scripts/** - Installation and setup scripts for DevOps tools
- **generators/** - Interactive configuration file generators
- **templates/** - Production-ready configuration templates
- **config/** - Shell configurations, aliases, and dotfiles
- **docs/** - Comprehensive documentation

### Script Architecture Pattern

All installation scripts follow this pattern:
1. **OS Detection**: Identify Linux distro/macOS and package manager
2. **Prerequisite Check**: Verify dependencies or install them
3. **Tool Installation**: Use official installation methods
4. **Post-install Configuration**: Start services, add users to groups
5. **Verification**: Confirm successful installation

Each tool has paired install/uninstall scripts for clean removal.

### Generator Architecture Pattern

Generators are interactive bash scripts that:
1. **Prompt for Configuration**: Ask user questions about desired setup
2. **Template Selection**: Choose appropriate template from `templates/`
3. **Variable Substitution**: Replace placeholders with user values using `envsubst` or `sed`
4. **File Generation**: Write configured file to current directory
5. **Next Steps**: Display commands to test/use the generated configuration

### Template Organization

Templates in `templates/` directory are organized by category:
- **dockerfiles/** - Multi-stage builds with security best practices
- **nginx/** - Production-grade web server configs
- **docker-compose/** - Complete application stacks
- **kubernetes/** - K8s resources with health checks and limits
- **helm/** - Chart scaffolding with multi-environment values
- **ci-cd/** - Pipeline configs for GitHub Actions, GitLab CI, Jenkins, CircleCI
- **terraform/** - IaC templates for AWS, Azure, GCP

### Configuration Management

The `config/` directory contains:
- **Shell configs**: .bashrc, .zshrc with modern defaults
- **aliases.sh**: 200+ DevOps shortcuts for Docker, K8s, Git, Terraform
- **starship.toml**: Cross-shell prompt configuration
- **tmux.conf**: Terminal multiplexer settings
- **nvim/**: Neovim configuration for development

## Implementation Guidelines

### When Creating New Installation Scripts

1. **Follow the pattern** in `scripts/install-docker.sh`:
   - Use `set -e` for early exit on errors
   - Detect OS before proceeding
   - Check if tool already installed: `command -v <tool> &> /dev/null`
   - Use official installation methods from tool documentation
   - Add user to groups if needed (e.g., docker group)
   - Display post-install instructions

2. **OS Support**: Target Ubuntu/Debian, CentOS/RHEL, Arch, and macOS
   ```bash
   if [ -f /etc/debian_version ]; then
       # Debian/Ubuntu
   elif [ -f /etc/redhat-release ]; then
       # CentOS/RHEL
   elif [[ "$OSTYPE" == "darwin"* ]]; then
       # macOS
   fi
   ```

3. **Create matching uninstall script** that:
   - Stops services
   - Removes packages
   - Cleans up config files
   - Removes users from groups

### When Creating Generators

1. **Interactive prompts** for configuration:
   ```bash
   read -p "Select language (node/python/go): " language
   read -p "Enter app name: " app_name
   read -p "Enter port [8080]: " port
   port=${port:-8080}  # Default value
   ```

2. **Variable substitution** with environment variables:
   ```bash
   export APP_NAME="$app_name"
   export APP_PORT="$port"
   envsubst < templates/deployment.yaml > deployment.yaml
   ```

3. **Provide helpful output** with next steps:
   ```bash
   echo "✅ Generated Dockerfile"
   echo "Next steps:"
   echo "  1. Review the generated file"
   echo "  2. docker build -t myapp ."
   echo "  3. docker run -p 8080:8080 myapp"
   ```

### When Creating Templates

1. **Use placeholders** for customization:
   ```dockerfile
   FROM ${BASE_IMAGE:-node:18-alpine}
   WORKDIR /app
   EXPOSE ${PORT:-3000}
   ```

2. **Include explanatory comments**:
   ```yaml
   # Kubernetes Deployment Template
   # Best practices included:
   # - Resource limits and requests
   # - Liveness and readiness probes
   # - Security context (non-root)
   ```

3. **Follow production best practices**:
   - Non-root users in containers
   - Resource limits in K8s manifests
   - Security headers in Nginx configs
   - Multi-stage builds for Docker

## Testing Approach

Test scripts in isolated environments:
```bash
# Test in fresh Ubuntu container
docker run -it --rm -v $(pwd):/workspace ubuntu:22.04 bash

# Inside container
cd /workspace
./scripts/install-<tool>.sh

# Verify installation
command -v <tool>
<tool> --version
```

For existing installations, test uninstall then reinstall to verify both scripts.

## Key Constraints

- **Cross-platform**: Must support multiple Linux distros, macOS, and WSL
- **Idempotent**: Scripts should handle already-installed tools gracefully
- **Official sources**: Always use official installation methods from tool documentation
- **Clean uninstall**: Every install script needs a matching uninstall script
- **No assumptions**: Don't assume test frameworks or commands exist - check first

## Implementation Priority

Per IMPLEMENTATION_GUIDE.md, implement in this order:
1. Core installation scripts (docker-compose, kubernetes, helm, terraform)
2. Configuration files (aliases.sh, .zshrc, starship.toml)
3. Essential generators (dockerfile, docker-compose, k8s-manifest)
4. Templates for above generators
5. Advanced generators (helm-chart, ci-pipeline, terraform)

## Documentation References

- **docs/TOOLS.md** - Complete list of 100+ tools to install
- **docs/SECURITY.md** - Security hardening guidelines
- **docs/ALIASES.md** - All DevOps aliases to implement
- **docs/TROUBLESHOOTING.md** - Common issues and solutions
- **IMPLEMENTATION_GUIDE.md** - Detailed implementation instructions
- **PROJECT_STRUCTURE.md** - Complete file structure specification

## Notes for Warp Agents

- Most scripts are **not yet implemented** - only install-docker.sh and setup-modern-cli.sh exist
- Follow patterns in existing scripts when creating new ones
- Reference official documentation for each tool's installation process
- Test in Docker containers before committing
- Use `shellcheck` to lint bash scripts for best practices
- Don't commit changes without explicit user request
- Always run `make test` after implementing installation scripts
