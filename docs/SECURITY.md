# 🔒 Security Hardening Guide

This guide covers security best practices implemented in this DevOps workspace setup.

## 🛡️ Overview

Security hardening is essential for any DevOps environment. This setup includes automated configurations for:
- SSH hardening
- Firewall configuration
- fail2ban setup
- GPG key management
- Container security scanning
- Infrastructure security checks

## 🔑 SSH Hardening

### Configuration Applied

The setup script configures `/etc/ssh/sshd_config` with security best practices:

```bash
# Disable root login
PermitRootLogin no

# Use key-based authentication only
PasswordAuthentication no
PubkeyAuthentication yes

# Disable empty passwords
PermitEmptyPasswords no

# Protocol version 2 only
Protocol 2

# Limit authentication attempts
MaxAuthTries 3
MaxSessions 5

# Disable X11 forwarding (unless needed)
X11Forwarding no

# Strong ciphers and algorithms
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512

# Timeout settings
ClientAliveInterval 300
ClientAliveCountMax 2

# Log level
LogLevel VERBOSE

# Disable unused authentication methods
ChallengeResponseAuthentication no
KerberosAuthentication no
GSSAPIAuthentication no
```

### SSH Key Generation

Generate strong SSH keys:

```bash
# Ed25519 (recommended)
ssh-keygen -t ed25519 -C "your_email@example.com"

# RSA 4096-bit (alternative)
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"

# Add to SSH agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

### SSH Audit

Check SSH configuration security:

```bash
# Install ssh-audit
pip install ssh-audit

# Audit server
ssh-audit localhost

# Audit specific host
ssh-audit your-server.com
```

## 🔥 Firewall Configuration

### UFW (Uncomplicated Firewall)

Basic UFW setup for common DevOps services:

```bash
# Enable UFW
sudo ufw enable

# Default policies
sudo ufw default deny incoming
sudo ufw default allow outgoing

# SSH (always enable before activating firewall!)
sudo ufw allow 22/tcp

# HTTP/HTTPS
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

# Docker Swarm
sudo ufw allow 2377/tcp  # cluster management
sudo ufw allow 7946/tcp  # node communication
sudo ufw allow 7946/udp  # node communication
sudo ufw allow 4789/udp  # overlay network

# Kubernetes
sudo ufw allow 6443/tcp  # API server
sudo ufw allow 2379:2380/tcp  # etcd
sudo ufw allow 10250/tcp  # kubelet
sudo ufw allow 10251/tcp  # kube-scheduler
sudo ufw allow 10252/tcp  # kube-controller
sudo ufw allow 10255/tcp  # read-only kubelet
sudo ufw allow 30000:32767/tcp  # NodePort services

# Monitoring
sudo ufw allow 9090/tcp  # Prometheus
sudo ufw allow 3000/tcp  # Grafana
sudo ufw allow 9093/tcp  # Alertmanager

# Jenkins
sudo ufw allow 8080/tcp

# Allow from specific IP
sudo ufw allow from 192.168.1.0/24 to any port 22

# Check status
sudo ufw status verbose
```

### iptables (Advanced)

For more granular control:

```bash
# Save current rules
sudo iptables-save > /tmp/iptables-backup

# Basic setup
sudo iptables -P INPUT DROP
sudo iptables -P FORWARD DROP
sudo iptables -P OUTPUT ACCEPT

# Allow loopback
sudo iptables -A INPUT -i lo -j ACCEPT

# Allow established connections
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Allow SSH
sudo iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW,ESTABLISHED -j ACCEPT

# Rate limiting SSH
sudo iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW -m recent --set
sudo iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW -m recent --update --seconds 60 --hitcount 4 -j DROP

# Save rules
sudo netfilter-persistent save
```

## 🚫 fail2ban Configuration

Automatically ban IPs with suspicious activity:

```bash
# Install fail2ban
sudo apt install fail2ban  # Debian/Ubuntu
sudo yum install fail2ban  # CentOS/RHEL

# Configure /etc/fail2ban/jail.local
[DEFAULT]
bantime = 3600
findtime = 600
maxretry = 3
destemail = admin@example.com
sendername = Fail2Ban
action = %(action_mwl)s

[sshd]
enabled = true
port = 22
logpath = %(sshd_log)s
backend = %(sshd_backend)s

[nginx-http-auth]
enabled = true
port = http,https
logpath = /var/log/nginx/error.log

[nginx-noscript]
enabled = true
port = http,https
logpath = /var/log/nginx/access.log

[nginx-badbots]
enabled = true
port = http,https
logpath = /var/log/nginx/access.log

[docker-auth]
enabled = true
port = 2376
logpath = /var/log/docker.log

# Start fail2ban
sudo systemctl enable fail2ban
sudo systemctl start fail2ban

# Check status
sudo fail2ban-client status
sudo fail2ban-client status sshd
```

## 🔐 GPG Key Management

### Generate GPG Key

```bash
# Generate key
gpg --full-generate-key
# Choose:
# - RSA and RSA
# - 4096 bits
# - No expiration (or set expiration)

# List keys
gpg --list-secret-keys --keyid-format LONG

# Export public key
gpg --armor --export YOUR_KEY_ID

# Sign Git commits
git config --global user.signingkey YOUR_KEY_ID
git config --global commit.gpgsign true
```

### Backup GPG Keys

```bash
# Backup private key (store securely!)
gpg --export-secret-keys --armor YOUR_EMAIL > private-key.asc

# Backup public key
gpg --export --armor YOUR_EMAIL > public-key.asc

# Restore keys
gpg --import private-key.asc
gpg --import public-key.asc
```

## 🐳 Container Security

### Docker Security Best Practices

```bash
# Run containers as non-root
docker run --user 1000:1000 image

# Read-only root filesystem
docker run --read-only image

# Drop capabilities
docker run --cap-drop=ALL --cap-add=NET_BIND_SERVICE image

# No new privileges
docker run --security-opt=no-new-privileges image

# Use secrets (not environment variables)
docker secret create my_secret secret.txt
docker service create --secret my_secret image

# Scan images with Trivy
trivy image nginx:latest

# Scan for high/critical vulnerabilities
trivy image --severity HIGH,CRITICAL nginx:latest
```

### Dockerfile Security

```dockerfile
# Use specific versions, not latest
FROM node:18.17.0-alpine

# Run as non-root user
RUN addgroup -g 1000 appuser && \
    adduser -D -u 1000 -G appuser appuser

# Copy files with proper ownership
COPY --chown=appuser:appuser . /app

# Switch to non-root user
USER appuser

# Use HEALTHCHECK
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD node healthcheck.js

# Minimize layers and clean up
RUN apt-get update && \
    apt-get install -y curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
```

### Docker Daemon Security

```json
// /etc/docker/daemon.json
{
  "icc": false,
  "userns-remap": "default",
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "10m",
    "max-file": "3"
  },
  "live-restore": true,
  "userland-proxy": false,
  "no-new-privileges": true
}
```

## ☸️ Kubernetes Security

### Pod Security

```yaml
# Pod Security Context
apiVersion: v1
kind: Pod
metadata:
  name: secure-pod
spec:
  securityContext:
    runAsNonRoot: true
    runAsUser: 1000
    fsGroup: 1000
    seccompProfile:
      type: RuntimeDefault
  containers:
  - name: app
    image: myapp:1.0
    securityContext:
      allowPrivilegeEscalation: false
      readOnlyRootFilesystem: true
      capabilities:
        drop:
        - ALL
    resources:
      limits:
        cpu: "1"
        memory: "512Mi"
      requests:
        cpu: "100m"
        memory: "128Mi"
```

### Network Policies

```yaml
# Deny all ingress traffic by default
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: deny-all-ingress
spec:
  podSelector: {}
  policyTypes:
  - Ingress

---
# Allow specific traffic
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend-to-backend
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes:
  - Ingress
  ingress:
  - from:
    - podSelector:
        matchLabels:
          app: frontend
    ports:
    - protocol: TCP
      port: 8080
```

### RBAC Best Practices

```yaml
# Minimal permissions role
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: pod-reader
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get", "list"]

---
# Bind to service account
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: read-pods
subjects:
- kind: ServiceAccount
  name: myapp
roleRef:
  kind: Role
  name: pod-reader
  apiGroup: rbac.authorization.k8s.io
```

## 🔍 Security Scanning Tools

### Trivy (Container & IaC Scanner)

```bash
# Scan Docker image
trivy image nginx:latest

# Scan filesystem
trivy fs /path/to/project

# Scan Kubernetes cluster
trivy k8s --report summary cluster

# Scan Terraform
trivy config terraform/
```

### Snyk (Dependency Scanner)

```bash
# Install Snyk CLI
npm install -g snyk

# Authenticate
snyk auth

# Test project
snyk test

# Monitor project
snyk monitor

# Test Docker image
snyk container test nginx:latest
```

### Checkov (IaC Security)

```bash
# Install Checkov
pip install checkov

# Scan Terraform
checkov -d terraform/

# Scan Kubernetes manifests
checkov -d k8s/

# Scan Dockerfile
checkov -f Dockerfile

# Skip specific checks
checkov -d . --skip-check CKV_DOCKER_2
```

## 🗝️ Secrets Management

### HashiCorp Vault

```bash
# Start Vault (dev mode)
vault server -dev

# Set environment
export VAULT_ADDR='http://127.0.0.1:8200'

# Write secret
vault kv put secret/myapp password=supersecret

# Read secret
vault kv get secret/myapp

# Use in scripts
PASSWORD=$(vault kv get -field=password secret/myapp)
```

### SOPS (Secrets OPerationS)

```bash
# Install SOPS
brew install sops  # macOS
sudo apt install sops  # Ubuntu

# Create encrypted file
sops --encrypt --age age1ql3z7hjy54pw3hyww5ayyfg7zqgvc7w3j2elw8zmrj2kg5sfn9aqmcac8p secret.yaml > secret.enc.yaml

# Edit encrypted file
sops secret.enc.yaml

# Decrypt
sops --decrypt secret.enc.yaml
```

## 📋 Security Checklist

- [ ] SSH key-based authentication enabled
- [ ] Root login disabled
- [ ] Firewall configured and enabled
- [ ] fail2ban installed and configured
- [ ] System packages regularly updated
- [ ] Docker daemon secured
- [ ] Container images scanned for vulnerabilities
- [ ] Kubernetes RBAC configured with least privilege
- [ ] Network policies applied
- [ ] Secrets managed securely (not in code)
- [ ] GPG keys for commit signing
- [ ] Audit logs enabled
- [ ] Regular security scans scheduled
- [ ] Backup and disaster recovery plan
- [ ] Security updates automated

## 🔄 Regular Maintenance

```bash
# Update system packages
sudo apt update && sudo apt upgrade -y  # Debian/Ubuntu
sudo yum update -y  # CentOS/RHEL

# Update Docker
sudo apt install docker-ce docker-ce-cli containerd.io

# Scan all running containers
for container in $(docker ps -q); do
  echo "Scanning $(docker inspect -f '{{.Name}}' $container)..."
  trivy image $(docker inspect -f '{{.Config.Image}}' $container)
done

# Check for failed login attempts
sudo lastb

# Review sudo access
sudo grep -i sudo /var/log/auth.log

# Audit open ports
sudo ss -tulpn
```

## 📚 Additional Resources

- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks/)
- [OWASP Docker Security Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Docker_Security_Cheat_Sheet.html)
- [Kubernetes Security Best Practices](https://kubernetes.io/docs/concepts/security/)
- [NSA Kubernetes Hardening Guide](https://www.nsa.gov/Press-Room/News-Highlights/Article/Article/2716980/)

---

**Security is a continuous process, not a one-time setup. Stay vigilant!**
