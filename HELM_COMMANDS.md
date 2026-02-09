# Todo App - Helm Installation Commands

## Available Installation Options

### Option 1: Direct Installation (Recommended)
```bash
helm install todo-app charts/todo-app/
```

### Option 2: With Custom Values
```bash
helm install todo-app charts/todo-app/ -f values.yaml
```

### Option 3: Dry Run (Test Installation)
```bash
helm install todo-app charts/todo-app/ --dry-run
```

## Before Installing

Make sure you're in the correct directory:
```bash
cd /mnt/e/new_setup/sunday_hack-2/
```

Verify your Kubernetes cluster is running:
```bash
kubectl cluster-info
```

## After Installation

Check the status:
```bash
helm status todo-app
```

View all resources created:
```bash
kubectl get all -l app.kubernetes.io/name=todo-app
```

Check pod status:
```bash
kubectl get pods -l app.kubernetes.io/name=todo-app
```

## Verification

To verify the installation was successful:
```bash
# Check if all pods are running
kubectl get pods -l app.kubernetes.io/name=todo-app

# Check services
kubectl get svc -l app.kubernetes.io/name=todo-app

# Check deployments
kubectl get deployments -l app.kubernetes.io/name=todo-app
```

## Accessing the Application

Once all pods are running, you can access the application depending on your setup:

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

Your Todo application is ready for deployment!