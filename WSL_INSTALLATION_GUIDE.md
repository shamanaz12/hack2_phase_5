# Todo App - WSL Installation Guide

## Important Note About Paths in WSL

In WSL, Windows drives are mounted under `/mnt/`. So the Windows path:
`E:\new_setup\sunday_hack-2\charts\todo-app\`

Becomes:
`/mnt/e/new_setup/sunday_hack-2/charts/todo-app/`

## Installation Commands in WSL

Navigate to the WSL filesystem and install:

### Option 1: Direct Installation (Recommended)
```bash
helm install todo-app /mnt/e/new_setup/sunday_hack-2/charts/todo-app/
```

### Option 2: Navigate to Directory First
```bash
cd /mnt/e/new_setup/sunday_hack-2
helm install todo-app charts/todo-app/
```

### Option 3: Dry Run (Test Installation)
```bash
helm install todo-app /mnt/e/new_setup/sunday_hack-2/charts/todo-app/ --dry-run
```

## Verification Commands in WSL

After installation, verify the deployment:

```bash
# Check Helm releases
helm list

# Check specific release status
helm status todo-app

# Check all resources for the app
kubectl get all -l app.kubernetes.io/name=todo-app

# Check pods specifically
kubectl get pods -l app.kubernetes.io/name=todo-app

# Check services specifically
kubectl get svc -l app.kubernetes.io/name=todo-app
```

## Expected Behavior

When you run the installation command, Helm will:
1. Process the templates in the chart
2. Apply the Kubernetes resources to your cluster
3. Create the backend and frontend deployments
4. Set up services, configmaps, and secrets
5. Configure any optional features based on values

## Troubleshooting in WSL

If you encounter issues:

1. **Check if the path exists**:
   ```bash
   ls -la /mnt/e/new_setup/sunday_hack-2/charts/todo-app/
   ```

2. **Verify Kubernetes connectivity**:
   ```bash
   kubectl cluster-info
   ```

3. **Check Helm installation**:
   ```bash
   helm version
   ```

4. **Check for errors in the installation**:
   ```bash
   helm status todo-app
   ```

## Accessing the Application

Once all pods are running, you can access the application depending on your Kubernetes setup:

For minikube:
```bash
minikube service todo-app-frontend-svc
```

For port forwarding:
```bash
kubectl port-forward service/todo-app-frontend-svc 3000:3000
```
Then access http://localhost:3000

## Uninstall

To remove the application:
```bash
helm uninstall todo-app
```

The Todo application is ready for deployment in WSL using the correct path format!