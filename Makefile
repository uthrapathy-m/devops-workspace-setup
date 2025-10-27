.PHONY: help install install-tools install-docker install-k8s install-terraform install-ansible install-jenkins uninstall clean test

help:
	@echo "DevOps Workspace Setup - Makefile Commands"
	@echo ""
	@echo "Installation:"
	@echo "  make install           - Install everything"
	@echo "  make install-tools     - Install modern CLI tools only"
	@echo "  make install-docker    - Install Docker and Docker Compose"
	@echo "  make install-k8s       - Install Kubernetes tools"
	@echo "  make install-terraform - Install Terraform"
	@echo "  make install-ansible   - Install Ansible"
	@echo "  make install-jenkins   - Install Jenkins"
	@echo ""
	@echo "Uninstallation:"
	@echo "  make uninstall         - Uninstall all tools"
	@echo "  make uninstall-docker  - Uninstall Docker"
	@echo "  make uninstall-k8s     - Uninstall Kubernetes tools"
	@echo ""
	@echo "Maintenance:"
	@echo "  make clean             - Clean up temporary files"
	@echo "  make update            - Update all tools"
	@echo "  make test              - Test installation"
	@echo ""
	@echo "Configuration:"
	@echo "  make config            - Apply configurations"
	@echo "  make aliases           - Load aliases"

install:
	@echo "🚀 Installing DevOps workspace..."
	chmod +x install.sh
	./install.sh

install-tools:
	@echo "🛠️  Installing modern CLI tools..."
	chmod +x scripts/setup-modern-cli.sh
	./scripts/setup-modern-cli.sh

install-docker:
	@echo "🐳 Installing Docker..."
	chmod +x scripts/install-docker.sh scripts/install-docker-compose.sh
	./scripts/install-docker.sh
	./scripts/install-docker-compose.sh

install-k8s:
	@echo "☸️  Installing Kubernetes tools..."
	chmod +x scripts/install-kubernetes.sh scripts/install-minikube.sh scripts/install-helm.sh
	./scripts/install-kubernetes.sh
	./scripts/install-minikube.sh
	./scripts/install-helm.sh

install-terraform:
	@echo "🏗️  Installing Terraform..."
	chmod +x scripts/install-terraform.sh
	./scripts/install-terraform.sh

install-ansible:
	@echo "🤖 Installing Ansible..."
	chmod +x scripts/install-ansible.sh
	./scripts/install-ansible.sh

install-jenkins:
	@echo "🔧 Installing Jenkins..."
	chmod +x scripts/install-jenkins.sh
	./scripts/install-jenkins.sh

uninstall:
	@echo "🗑️  Uninstalling all tools..."
	chmod +x scripts/uninstall-all.sh
	./scripts/uninstall-all.sh

uninstall-docker:
	@echo "🗑️  Uninstalling Docker..."
	chmod +x scripts/uninstall-docker.sh
	./scripts/uninstall-docker.sh

uninstall-k8s:
	@echo "🗑️  Uninstalling Kubernetes..."
	chmod +x scripts/uninstall-kubernetes.sh
	./scripts/uninstall-kubernetes.sh

clean:
	@echo "🧹 Cleaning up..."
	rm -rf tmp/ temp/ *.log
	find . -name "*.swp" -delete
	find . -name "*~" -delete

update:
	@echo "🔄 Updating tools..."
	git pull origin main
	./install.sh --update

test:
	@echo "🧪 Testing installation..."
	@echo "Checking Docker..."
	@command -v docker >/dev/null 2>&1 && echo "✓ Docker installed" || echo "✗ Docker not found"
	@echo "Checking kubectl..."
	@command -v kubectl >/dev/null 2>&1 && echo "✓ kubectl installed" || echo "✗ kubectl not found"
	@echo "Checking helm..."
	@command -v helm >/dev/null 2>&1 && echo "✓ Helm installed" || echo "✗ Helm not found"
	@echo "Checking terraform..."
	@command -v terraform >/dev/null 2>&1 && echo "✓ Terraform installed" || echo "✗ Terraform not found"
	@echo "Checking modern CLI tools..."
	@command -v eza >/dev/null 2>&1 && echo "✓ eza installed" || echo "✗ eza not found"
	@command -v bat >/dev/null 2>&1 && echo "✓ bat installed" || echo "✗ bat not found"
	@command -v fzf >/dev/null 2>&1 && echo "✓ fzf installed" || echo "✗ fzf not found"
	@command -v zoxide >/dev/null 2>&1 && echo "✓ zoxide installed" || echo "✗ zoxide not found"

config:
	@echo "⚙️  Applying configurations..."
	chmod +x scripts/setup-terminal.sh
	./scripts/setup-terminal.sh

aliases:
	@echo "⚡ Loading aliases..."
	@echo "Add this to your shell config:"
	@echo "source $(PWD)/config/aliases.sh"
