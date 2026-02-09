# Installing Helm in WSL - Complete Guide

## Issue: Helm Not Found

If you encounter "helm: command not found" in WSL, you need to install Helm first.

## Solution 1: Install Helm using Official Script

```bash
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
```

## Solution 2: Install using Snap (Recommended)

```bash
sudo snap install helm --classic
```

## Solution 3: Install using Package Managers

### Using apt (Ubuntu/Debian):
```bash
curl https://baltocdn.com/helm/signing.asc | gpg --dearmor | sudo tee /usr/share/keyrings/helm.gpg > /dev/null
sudo apt-get update
sudo apt-get install apt-transport-https --yes
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/helm.gpg] https://baltocdn.com/helm/stable/debian/ all main" | sudo tee /etc/apt/sources.list.d/helm-stable-debian.list
sudo apt-get update
sudo apt-get install helm
```

### Using yum (CentOS/RHEL/Fedora):
```bash
curl https://baltocdn.com/helm/signing.asc | sudo rpm --import -
sudo curl -fsSL -o /etc/yum.repos.d/helm.repo https://baltocdn.com/helm/stable/rpm/helm.repo
sudo yum install helm
```

## Verify Helm Installation

After installation, verify Helm is working:

```bash
helm version
```

You should see output similar to:
```
version.BuildInfo{Version:"v3.x.x", GitCommit:"...", GitTreeState:"clean", GoVersion:"go1.x.x"}
```

## Prerequisites Check

Before installing the Todo application, ensure you have:

1. **Kubernetes cluster running** (e.g., minikube, kind, k3s, or connected to remote cluster)
2. **kubectl installed and configured**

Install kubectl if needed:
```bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
```

Verify kubectl:
```bash
kubectl version --client
```

## Verify Kubernetes Connectivity

Ensure kubectl can connect to your cluster:
```bash
kubectl cluster-info
```

## Complete Setup Verification

After installing Helm and ensuring kubectl works:

```bash
# Check Helm version
helm version

# Check kubectl version
kubectl version --client

# Verify cluster connectivity
kubectl cluster-info
```

## Install Todo Application

Once Helm is installed and verified:

```bash
# Navigate to the project directory
cd /mnt/e/new_setup/sunday_hack-2/

# Install the Todo application
helm install todo-app charts/todo-app/
```

## Troubleshooting Helm Installation

### If you get permission errors with curl method:
```bash
chmod +x get-helm-3
./get-helm-3
```

### If snap installation fails:
```bash
sudo apt update
sudo apt install snapd
sudo snap install helm --classic
```

### If Helm commands still not found after installation:
```bash
# Add Helm to PATH if needed
export PATH=$PATH:~/.local/bin
# Or reload your shell
source ~/.bashrc
```

## Alternative: Install Helm with Package Manager

If the above methods don't work, try using your distribution's package manager:

For Ubuntu/Debian:
```bash
sudo apt update
sudo apt install helm
```

For Fedora:
```bash
sudo dnf install helm
```

## Verify Everything Works Together

After installing Helm, verify all components work together:

```bash
# Check Helm
helm version

# Check kubectl
kubectl version

# List any existing releases
helm list

# Check cluster status
kubectl cluster-info
```

Your WSL environment should now be ready to install the Todo application with Helm!