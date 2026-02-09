# Todo App - WSL Deployment Instructions

## Overview
The Todo application Kubernetes setup is complete and ready for deployment in WSL. This document provides instructions for deploying the application in your WSL environment.

## Prerequisites
Before deploying, ensure your WSL environment has:

1. **Kubernetes cluster** (e.g., minikube, kind, or connected to remote cluster)
2. **Helm 3.x** installed
3. **kubectl** installed and configured to connect to your cluster

## Verification Steps
To verify that all files are accessible in WSL:

1. Start WSL
2. Run the verification script:
   ```bash
   chmod +x /mnt/e/new_setup/sunday_hack-2/verify_wsl_setup.sh
   /mnt/e/new_setup/sunday_hack-2/verify_wsl_setup.sh
   ```

## Deployment Steps

1. Start your WSL terminal
2. Navigate to the shared directory:
   ```bash
   cd /mnt/e/new_setup/sunday_hack-2
   ```

3. Ensure your Kubernetes cluster is running:
   ```bash
   kubectl cluster-info
   ```

4. Install the Todo application using Helm:
   ```bash
   helm install todo-app charts/todo-app/
   ```

5. Verify the installation:
   ```bash
   helm status todo-app
   kubectl get pods -l app.kubernetes.io/name=todo-app
   ```

## Alternative Installations

### With Custom Values
```bash
helm install todo-app charts/todo-app/ -f custom-values.yaml
```

### With Security Features Enabled
```bash
helm install todo-app charts/todo-app/ \
  --set rbac.enabled=true \
  --set networkPolicy.enabled=true
```

### With Internal Database
```bash
helm install todo-app charts/todo-app/ \
  --set database.enabled=true
```

## Verification Commands

After installation, verify the deployment:

```bash
# Check Helm release
helm status todo-app

# Check all resources
kubectl get all -l app.kubernetes.io/name=todo-app

# Check pods
kubectl get pods -l app.kubernetes.io/name=todo-app

# Check services
kubectl get svc -l app.kubernetes.io/name=todo-app

# View logs
kubectl logs -l app=backend
kubectl logs -l app=frontend
```

## Accessing the Application

Depending on your Kubernetes setup:

### If using LoadBalancer service:
```bash
kubectl get svc todo-app-frontend-svc
```
Then access the external IP address shown.

### If using minikube:
```bash
minikube service todo-app-frontend-svc
```

### For local access via port forwarding:
```bash
kubectl port-forward service/todo-app-frontend-svc 3000:3000
```
Then access the application at http://localhost:3000

## Troubleshooting

If you encounter issues:

1. Check if all pods are running:
   ```bash
   kubectl get pods -l app.kubernetes.io/name=todo-app
   ```

2. Check pod logs:
   ```bash
   kubectl logs -l app=backend
   kubectl logs -l app=frontend
   ```

3. Describe problematic pods:
   ```bash
   kubectl describe pod <pod-name>
   ```

## Uninstall

To remove the application:
```bash
helm uninstall todo-app
```

## Complete Command Reference

For a full list of commands, refer to:
- COMMAND_REFERENCE.md in the main directory
- The README.md in the Helm chart directory

Your Todo application is now ready for deployment on Kubernetes via WSL!