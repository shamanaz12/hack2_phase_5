# Todo App - Post-Installation Verification Guide

## After Installing the Todo Application

Once you've installed the Todo application using Helm, use these commands to verify the installation:

### 1. Check Helm Releases
```bash
helm list
```
This will show all installed Helm releases, including your todo-app release.

### 2. Check Specific Release Status
```bash
helm status todo-app
```
This provides detailed status information about your todo-app release, including any issues.

### 3. Check All Kubernetes Resources
```bash
kubectl get all
```
This shows all resources in the default namespace. To focus on your app:
```bash
kubectl get all -l app.kubernetes.io/name=todo-app
```

### 4. Check Specific Resource Types
```bash
# Check pods
kubectl get pods -l app.kubernetes.io/name=todo-app

# Check services
kubectl get svc -l app.kubernetes.io/name=todo-app

# Check deployments
kubectl get deployments -l app.kubernetes.io/name=todo-app

# Check configmaps
kubectl get configmaps -l app.kubernetes.io/name=todo-app

# Check secrets
kubectl get secrets -l app.kubernetes.io/name=todo-app
```

### 5. Check Pod Logs
```bash
# Backend logs
kubectl logs -l app=backend

# Frontend logs
kubectl logs -l app=frontend

# Follow logs in real-time
kubectl logs -l app=backend -f
kubectl logs -l app=frontend -f
```

### 6. Describe Resources (for detailed info)
```bash
# Describe backend deployment
kubectl describe deployment/todo-app-backend

# Describe frontend deployment
kubectl describe deployment/todo-app-frontend

# Describe service
kubectl describe svc/todo-app-frontend-svc
```

## Expected Results

After successful installation, you should see:

1. **Deployments**: Both backend and frontend deployments with READY pods matching DESIRED
2. **Services**: Services for both backend and frontend
3. **Pods**: All pods in Running status
4. **ConfigMaps/Secrets**: Configuration resources created

Example expected output:
```
NAME                                    READY   STATUS    RESTARTS   AGE
pod/todo-app-backend-xxx                1/1     Running   0          5m
pod/todo-app-frontend-xxx               1/1     Running   0          5m

NAME                                    TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)
service/todo-app-backend-svc            ClusterIP   10.96.xxx.xxx   <none>        8000/TCP
service/todo-app-frontend-svc           ClusterIP   10.96.xxx.xxx   <none>        3000/TCP

NAME                               READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/todo-app-backend   1/1     1            1           5m
deployment.apps/todo-app-frontend  1/1     1            1           5m
```

## Troubleshooting

If resources are not in the expected state:

1. **Check pod status**:
   ```bash
   kubectl get pods -l app.kubernetes.io/name=todo-app
   ```

2. **Check pod logs**:
   ```bash
   kubectl logs -l app=backend
   kubectl logs -l app=frontend
   ```

3. **Describe problematic pods**:
   ```bash
   kubectl describe pod <pod-name>
   ```

4. **Check events**:
   ```bash
   kubectl get events --sort-by='.metadata.creationTimestamp'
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

## Uninstalling

To remove the application:
```bash
helm uninstall todo-app
```

Your Todo application is now ready to be verified after installation!