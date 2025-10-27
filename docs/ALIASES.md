# ⚡ DevOps Productive Aliases

This document contains all the productive aliases included in this DevOps workspace setup.

## 🐳 Docker Aliases

### Container Management
```bash
# List containers
alias dps='docker ps'
alias dpsa='docker ps -a'
alias dpsq='docker ps -q'

# Start/Stop/Restart containers
alias dstart='docker start'
alias dstop='docker stop'
alias drestart='docker restart'

# Remove containers
alias drm='docker rm'
alias drmf='docker rm -f'
alias drma='docker rm $(docker ps -aq)'
alias drmaf='docker rm -f $(docker ps -aq)'

# Execute commands in containers
alias dex='docker exec -it'
alias dexsh='docker exec -it $1 sh'
alias dexbash='docker exec -it $1 bash'

# Container logs
alias dlogs='docker logs'
alias dlogsf='docker logs -f'
alias dlogstail='docker logs --tail 100 -f'

# Container inspection
alias dinspect='docker inspect'
alias dstats='docker stats'
alias dtop='docker top'
```

### Image Management
```bash
# List images
alias di='docker images'
alias dis='docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}"'

# Build images
alias dbuild='docker build'
alias dbuildt='docker build -t'

# Pull/Push images
alias dpull='docker pull'
alias dpush='docker push'

# Remove images
alias drmi='docker rmi'
alias drmif='docker rmi -f'
alias drmiu='docker rmi $(docker images -f "dangling=true" -q)'

# Image inspection
alias dhistory='docker history'
alias disize='docker images --format "{{.Repository}}:{{.Tag}}" | xargs docker inspect -f "{{ .Size }}" | numfmt --to=iec'
```

### Docker Compose
```bash
# Basic operations
alias dc='docker-compose'
alias dcup='docker-compose up'
alias dcupd='docker-compose up -d'
alias dcdown='docker-compose down'
alias dcrestart='docker-compose restart'

# Logs and build
alias dclogs='docker-compose logs'
alias dclogsf='docker-compose logs -f'
alias dcbuild='docker-compose build'
alias dcpull='docker-compose pull'

# Service management
alias dcps='docker-compose ps'
alias dcstop='docker-compose stop'
alias dcstart='docker-compose start'
alias dcexec='docker-compose exec'
```

### Docker System
```bash
# System information
alias dinfo='docker info'
alias dversion='docker version'
alias ddisk='docker system df'

# Cleanup
alias dprune='docker system prune'
alias dprunea='docker system prune -a'
alias dprunev='docker volume prune'
alias dprunen='docker network prune'

# Network
alias dnet='docker network ls'
alias dnetinspect='docker network inspect'

# Volume
alias dvol='docker volume ls'
alias dvolinspect='docker volume inspect'
alias dvolrm='docker volume rm'
```

### Advanced Docker
```bash
# Dive into image layers
alias ddive='dive'

# Container resource usage
alias dctop='ctop'

# Docker TUI
alias lazyd='lazydocker'

# Quick container run
alias drun='docker run --rm -it'
alias drunp='docker run --rm -it -p'
```

## ☸️ Kubernetes Aliases

### Basic Operations
```bash
# kubectl shorthand
alias k='kubectl'
alias kc='kubectl'

# Get resources
alias kg='kubectl get'
alias kgp='kubectl get pods'
alias kgpa='kubectl get pods --all-namespaces'
alias kgd='kubectl get deployments'
alias kgs='kubectl get services'
alias kgn='kubectl get nodes'
alias kgi='kubectl get ingress'
alias kgcm='kubectl get configmaps'
alias kgsec='kubectl get secrets'
alias kgns='kubectl get namespaces'

# Describe resources
alias kd='kubectl describe'
alias kdp='kubectl describe pod'
alias kdd='kubectl describe deployment'
alias kds='kubectl describe service'
alias kdn='kubectl describe node'

# Delete resources
alias kdel='kubectl delete'
alias kdelp='kubectl delete pod'
alias kdeld='kubectl delete deployment'
alias kdels='kubectl delete service'

# Apply/Create
alias ka='kubectl apply -f'
alias kcreate='kubectl create'
alias kdry='kubectl apply --dry-run=client -o yaml'
```

### Pod Operations
```bash
# Execute commands in pods
alias kex='kubectl exec -it'
alias kexsh='kubectl exec -it $1 -- sh'
alias kexbash='kubectl exec -it $1 -- bash'

# Pod logs
alias kl='kubectl logs'
alias klf='kubectl logs -f'
alias klp='kubectl logs -p'  # previous container logs
alias kltail='kubectl logs --tail=100 -f'

# Port forwarding
alias kpf='kubectl port-forward'

# Pod debugging
alias kdebug='kubectl run debug-pod --rm -it --image=busybox -- sh'
```

### Context and Namespace
```bash
# Context management
alias kctx='kubectx'
alias kcon='kubectl config get-contexts'
alias kuse='kubectl config use-context'
alias kcurrent='kubectl config current-context'

# Namespace management
alias kns='kubens'
alias kgns='kubectl get namespaces'
alias ksn='kubectl config set-context --current --namespace'
```

### Helm
```bash
# Helm operations
alias h='helm'
alias hl='helm list'
alias hla='helm list --all-namespaces'
alias hi='helm install'
alias hu='helm upgrade'
alias hup='helm upgrade --install'
alias hdel='helm delete'
alias hget='helm get'
alias hshow='helm show'
alias hrepo='helm repo'
alias hrepoup='helm repo update'
```

### Kubernetes TUI and Tools
```bash
# k9s TUI
alias k9='k9s'

# Stern for multi-pod logs
alias stern='stern'

# Quick cluster info
alias kinfo='kubectl cluster-info'
alias kversion='kubectl version --short'
alias knodes='kubectl get nodes -o wide'
alias kpods='kubectl get pods -o wide --all-namespaces'
```

### Advanced Kubernetes
```bash
# Resource usage
alias ktop='kubectl top nodes'
alias ktopp='kubectl top pods'

# YAML output
alias kgy='kubectl get -o yaml'
alias kdyaml='kubectl delete --dry-run=client -o yaml'

# JSON output with jq
alias kgjson='kubectl get -o json | jq'

# Watch resources
alias kgpw='kubectl get pods --watch'
alias kgdw='kubectl get deployments --watch'

# Quick pod shell
alias kshell='kubectl run shell --rm -it --image=nicolaka/netshoot -- bash'

# Copy files
alias kcp='kubectl cp'

# Scale deployments
alias kscale='kubectl scale deployment'

# Rollout management
alias krollout='kubectl rollout'
alias krollstat='kubectl rollout status'
alias krollhist='kubectl rollout history'
alias krollback='kubectl rollout undo'
```

## 🔧 Git Aliases

### Status and Info
```bash
alias g='git'
alias gs='git status'
alias gss='git status -s'
alias gst='git status'

# Log viewing
alias gl='git log'
alias glo='git log --oneline'
alias glog='git log --oneline --graph --decorate'
alias gloga='git log --oneline --graph --decorate --all'
alias glol='git log --graph --pretty=format:"%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset" --abbrev-commit'
```

### Branch Management
```bash
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gbD='git branch -D'

# Checkout
alias gco='git checkout'
alias gcb='git checkout -b'
alias gcom='git checkout main || git checkout master'
alias gcod='git checkout develop'
```

### Commit Operations
```bash
alias ga='git add'
alias gaa='git add .'
alias gap='git add -p'

alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gcam='git commit -am'
alias gcan='git commit --amend --no-edit'

# Quick commit
alias gcmsg='git commit -m'
alias gcsm='git commit -s -m'  # signed commit
```

### Remote Operations
```bash
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gpo='git push origin'
alias gpom='git push origin main || git push origin master'

alias gpl='git pull'
alias gplo='git pull origin'
alias gplom='git pull origin main || git pull origin master'
alias gplr='git pull --rebase'

alias gf='git fetch'
alias gfa='git fetch --all'
alias gfo='git fetch origin'
```

### Diff and Show
```bash
alias gd='git diff'
alias gdc='git diff --cached'
alias gds='git diff --stat'
alias gdh='git diff HEAD'

alias gshow='git show'
alias gsh='git show'
```

### Stash Operations
```bash
alias gsta='git stash'
alias gstap='git stash pop'
alias gstal='git stash list'
alias gstaa='git stash apply'
alias gstad='git stash drop'
```

### Rebase and Reset
```bash
alias grb='git rebase'
alias grbi='git rebase -i'
alias grbc='git rebase --continue'
alias grba='git rebase --abort'

alias grs='git reset'
alias grsh='git reset --hard'
alias grsm='git reset --mixed'
```

### Advanced Git
```bash
# Clean operations
alias gclean='git clean -fd'
alias gcleanx='git clean -fdx'

# Git aliases
alias gconf='git config --list'

# Merge
alias gm='git merge'
alias gma='git merge --abort'

# Cherry-pick
alias gcp='git cherry-pick'
alias gcpc='git cherry-pick --continue'
alias gcpa='git cherry-pick --abort'

# Tags
alias gt='git tag'
alias gts='git tag -s'  # signed tag
alias gtv='git tag | sort -V'

# LazyGit TUI
alias lg='lazygit'

# Quick push with upstream
alias gpsu='git push --set-upstream origin $(git branch --show-current)'
```

## 💻 System Aliases

### Directory Navigation
```bash
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# Common directories
alias home='cd ~'
alias dl='cd ~/Downloads'
alias docs='cd ~/Documents'
alias proj='cd ~/Projects'
```

### File Operations
```bash
# List files (using eza if available, otherwise ls)
alias ls='eza --icons --group-directories-first'
alias ll='eza -l --icons --group-directories-first'
alias la='eza -la --icons --group-directories-first'
alias lt='eza --tree --level=2 --icons'
alias l='eza -lah --icons --group-directories-first'

# Fallback if eza not installed
# alias ls='ls --color=auto'
# alias ll='ls -lh'
# alias la='ls -lAh'
# alias l='ls -CF'

# Better cat
alias cat='bat'
alias c='bat'

# Better find
alias find='fd'

# Better grep
alias grep='rg'

# Disk usage
alias du='dust'
alias df='duf'

# Process management
alias ps='procs'
alias psg='procs | grep'
```

### System Monitoring
```bash
# System monitor
alias top='btop'
alias htop='btop'

# Network
alias ports='sudo ss -tulpn'
alias listening='sudo lsof -iTCP -sTCP:LISTEN -n -P'
alias myip='curl ifconfig.me'
alias localip='ip addr show | grep "inet " | grep -v 127.0.0.1'

# Speed test
alias speedtest='speedtest-cli'

# System info
alias sysinfo='neofetch'
```

### File Searching
```bash
# Interactive search
alias fzfp='fzf --preview "bat --color=always {}"'

# Find and edit
alias fv='vim $(fzf)'

# Search in files
alias rga='rg --hidden --no-ignore'
```

## 🔧 Terraform Aliases

```bash
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfaa='terraform apply -auto-approve'
alias tfd='terraform destroy'
alias tfda='terraform destroy -auto-approve'
alias tff='terraform fmt'
alias tfv='terraform validate'
alias tfo='terraform output'
alias tfs='terraform show'
alias tfw='terraform workspace'
```

## 🤖 Ansible Aliases

```bash
alias ap='ansible-playbook'
alias apv='ansible-playbook --verbose'
alias apc='ansible-playbook --check'
alias apd='ansible-playbook --diff'
alias ai='ansible-inventory'
alias ag='ansible-galaxy'
alias av='ansible-vault'
```

## ☁️ Cloud Provider Aliases

### AWS
```bash
alias aws='aws'
alias awsls='aws s3 ls'
alias awscp='aws s3 cp'
alias awsrm='aws s3 rm'
alias ec2='aws ec2 describe-instances'
alias ec2ls='aws ec2 describe-instances --query "Reservations[*].Instances[*].[InstanceId,State.Name,InstanceType,PublicIpAddress,Tags[?Key=='\''Name'\''].Value|[0]]" --output table'
```

### Azure
```bash
alias az='az'
alias azls='az resource list'
alias azvm='az vm list'
alias azlogin='az login'
```

### GCP
```bash
alias gcp='gcloud'
alias gcpls='gcloud compute instances list'
alias gcpvm='gcloud compute instances'
alias gcplogin='gcloud auth login'
```

## 🚀 Productivity Aliases

```bash
# Quick edit configs
alias zshrc='vim ~/.zshrc'
alias bashrc='vim ~/.bashrc'
alias vimrc='vim ~/.vimrc'
alias nvimrc='nvim ~/.config/nvim/init.lua'

# Reload shell
alias reload='source ~/.zshrc || source ~/.bashrc'

# Make and change directory
alias mkcd='mkdir -p $1 && cd $1'

# Quick server
alias serve='python3 -m http.server'
alias servenode='npx http-server'

# Copy with progress
alias cpv='rsync -ah --progress'

# Extract any archive
alias extract='dtrx'

# Weather
alias weather='curl wttr.in'

# Clipboard
alias clip='xclip -selection clipboard'
alias paste='xclip -o'
```

## 📝 Development Aliases

```bash
# Python
alias py='python3'
alias pip='pip3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'

# Node.js
alias ni='npm install'
alias nid='npm install --save-dev'
alias nig='npm install -g'
alias nr='npm run'
alias nrs='npm run start'
alias nrd='npm run dev'
alias nrt='npm run test'
alias nrb='npm run build'

# Docker development
alias devup='docker-compose -f docker-compose.dev.yml up -d'
alias devdown='docker-compose -f docker-compose.dev.yml down'
alias devlogs='docker-compose -f docker-compose.dev.yml logs -f'
```

## 🔍 Debugging Aliases

```bash
# Network debugging
alias ping='ping -c 5'
alias pingg='ping 8.8.8.8'
alias dig='dig +short'
alias trace='traceroute'
alias scan='nmap'

# Process debugging
alias killport='kill -9 $(lsof -t -i:$1)'

# Disk space hogs
alias ducks='du -cks * | sort -rn | head -11'

# Find large files
alias findbig='find . -type f -size +100M'
```

## 💡 Helper Functions

Some aliases work better as functions. Add these to your shell config:

```bash
# Create and enter directory
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Extract any archive
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2)   tar xjf "$1"     ;;
            *.tar.gz)    tar xzf "$1"     ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar x "$1"     ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xf "$1"      ;;
            *.tbz2)      tar xjf "$1"     ;;
            *.tgz)       tar xzf "$1"     ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *)           echo "'$1' cannot be extracted" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Git commit with conventional commits
gccm() {
    git commit -m "$1: $2"
}

# Docker run with automatic cleanup
drunrm() {
    docker run --rm -it "$@"
}

# Kubernetes get pod logs by label
klogsl() {
    kubectl logs -f $(kubectl get pods -l "$1" -o jsonpath='{.items[0].metadata.name}')
}

# Port forward first pod matching label
kpfl() {
    kubectl port-forward $(kubectl get pods -l "$1" -o jsonpath='{.items[0].metadata.name}') "$2"
}
```

---

## 📋 Loading Aliases

These aliases are automatically loaded from:
- **Linux/macOS**: `config/aliases.sh` → sourced in `.bashrc`/`.zshrc`
- **Windows**: `config/aliases.ps1` → sourced in PowerShell profile

To manually load:
```bash
# Bash/Zsh
source ~/devops-workspace-setup/config/aliases.sh

# PowerShell
. ~\devops-workspace-setup\config\aliases.ps1
```

## 🎯 Customization

Feel free to customize these aliases in the config files. After making changes:

```bash
# Reload your shell configuration
source ~/.zshrc  # for Zsh
source ~/.bashrc # for Bash
```

---

**Pro tip**: Use `alias` command to list all your current aliases, and `type <alias>` to see what an alias does!
