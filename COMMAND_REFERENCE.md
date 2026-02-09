# Todo App - Command Reference Guide

This document provides a comprehensive list of all commands needed to manage the Todo application on Kubernetes.

## Table of Contents
- [Helm Commands](#helm-commands)
- [Kubernetes Commands](#kubernetes-commands)
- [Deployment Commands](#deployment-commands)
- [Monitoring Commands](#monitoring-commands)
- [Troubleshooting Commands](#troubleshooting-commands)
- [Security Commands](#security-commands)
- [Scaling Commands](#scaling-commands)

## Helm Commands

### Installation
```bash
# Install the chart with default values
helm install todo-app charts/todo-app

# Install with custom values
helm install todo-app charts/todo-app -f custom-values.yaml

# Install in specific namespace
helm install todo-app charts/todo-app --namespace todo-app --create-namespace

# Dry run (template only, no installation)
helm template todo-app charts/todo-app --debug
```

### Upgrades
```bash
# Upgrade with new configuration
helm upgrade todo-app charts/todo-app -f custom-values.yaml

# Upgrade with new image
helm upgrade todo-app charts/todo-app --set backend.image.tag=new-version
helm upgrade todo-app charts/todo-app --set frontend.image.tag=new-version

# Upgrade with single parameter change
helm upgrade todo-app charts/todo-app --set backend.replicaCount=5
```

### Status & Management
```bash
# Check release status
helm status todo-app

# List all releases
helm list

# Get all manifest details
helm get all todo-app

# Check chart information
helm show chart todo-app

# Check values
helm get values todo-app

# Rollback to previous version
helm rollback todo-app

# Uninstall the release
helm uninstall todo-app
```

### Chart Development
```bash
# Validate chart syntax
helm lint charts/todo-app

# Package the chart
helm package charts/todo-app

# Dependency management (if any)
helm dependency update charts/todo-app
```

## Kubernetes Commands

### Resource Management
```bash
# Get all resources for the todo app
kubectl get all -l app.kubernetes.io/name=todo-app

# Get pods
kubectl get pods -l app.kubernetes.io/name=todo-app

# Get services
kubectl get svc -l app.kubernetes.io/name=todo-app

# Get deployments
kubectl get deployments -l app.kubernetes.io/name=todo-app

# Get configmaps
kubectl get configmaps -l app.kubernetes.io/name=todo-app

# Get secrets
kubectl get secrets -l app.kubernetes.io/name=todo-app

# Get persistent volume claims
kubectl get pvc -l app.kubernetes.io/name=todo-app
```

### Describe Commands
```bash
# Describe backend deployment
kubectl describe deployment/todo-app-backend

# Describe frontend deployment
kubectl describe deployment/todo-app-frontend

# Describe backend service
kubectl describe service/todo-app-backend-svc

# Describe frontend service
kubectl describe service/todo-app-frontend-svc

# Describe pod (replace POD_NAME with actual pod name)
kubectl describe pod POD_NAME
```

### Logs & Monitoring
```bash
# View backend logs
kubectl logs -l app=backend -f

# View frontend logs
kubectl logs -l app=frontend -f

# View logs for specific deployment
kubectl logs deployment/todo-app-backend
kubectl logs deployment/todo-app-frontend

# View logs for last hour
kubectl logs -l app=backend --since=1h

# Follow logs in real-time
kubectl logs -l app=backend -f
```

### Exec & Debugging
```bash
# Execute command in backend container
kubectl exec -it deployment/todo-app-backend -- /bin/sh

# Execute command in frontend container
kubectl exec -it deployment/todo-app-frontend -- /bin/sh

# Copy file from pod to local
kubectl cp <namespace>/<pod-name>:<remote-path> <local-path>

# Copy file from local to pod
kubectl cp <local-path> <namespace>/<pod-name>:<remote-path>
```

## Deployment Commands

### Basic Deployment
```bash
# Deploy with default settings
helm install todo-app charts/todo-app

# Deploy with custom configuration
helm install todo-app charts/todo-app \
  --set backend.replicaCount=3 \
  --set frontend.replicaCount=2 \
  --set backend.image.tag=v1.0.0 \
  --set frontend.image.tag=v1.0.0
```

### Security-Enabled Deployment
```bash
# Deploy with all security features enabled
helm install todo-app charts/todo-app \
  --set rbac.enabled=true \
  --set networkPolicy.enabled=true
```

### Database Deployment
```bash
# Deploy with internal database
helm install todo-app charts/todo-app \
  --set database.enabled=true \
  --set database.persistence.size=10Gi
```

### Monitoring & Logging Deployment
```bash
# Deploy with monitoring enabled
helm install todo-app charts/todo-app \
  --set monitoring.enabled=true

# Deploy with logging enabled
helm install todo-app charts/todo-app \
  --set logging.enabled=true

# Deploy with both monitoring and logging
helm install todo-app charts/todo-app \
  --set monitoring.enabled=true \
  --set logging.enabled=true
```

## Monitoring Commands

### Resource Usage
```bash
# Check node resource usage
kubectl top nodes

# Check pod resource usage
kubectl top pods -l app.kubernetes.io/name=todo-app

# Check specific deployment resource usage
kubectl top pods -l app=backend
kubectl top pods -l app=frontend
```

### Events
```bash
# View recent events
kubectl get events --sort-by='.metadata.creationTimestamp'

# View events for specific namespace
kubectl get events -n <namespace> --sort-by='.metadata.creationTimestamp'

# View events for specific resource
kubectl get events --field-selector involvedObject.name=todo-app-backend
```

### Metrics
```bash
# Get metrics for pods
kubectl get --raw "/apis/metrics.k8s.io/v1beta1/pods" | jq '.'

# Get metrics for nodes
kubectl get --raw "/apis/metrics.k8s.io/v1beta1/nodes" | jq '.'
```

## Troubleshooting Commands

### Common Issues
```bash
# Check if pods are running
kubectl get pods -l app.kubernetes.io/name=todo-app

# Check pod status details
kubectl describe pods -l app.kubernetes.io/name=todo-app

# Check service configuration
kubectl describe svc -l app.kubernetes.io/name=todo-app

# Check deployment status
kubectl describe deployment -l app.kubernetes.io/name=todo-app

# Check if services are accessible
kubectl get endpoints -l app.kubernetes.io/name=todo-app
```

### Configuration Issues
```bash
# Check ConfigMap values
kubectl get configmap todo-app-config -o yaml

# Check Secret values (be careful with sensitive data)
kubectl get secret todo-app-secrets -o yaml

# Check if environment variables are set correctly
kubectl exec -it deployment/todo-app-backend -- env | grep TODO
```

### Network Issues
```bash
# Test connectivity between services
kubectl exec -it deployment/todo-app-frontend -- ping todo-app-backend-svc

# Check network policies
kubectl get networkpolicy -l app.kubernetes.io/name=todo-app

# Check if ingress is configured
kubectl get ingress -l app.kubernetes.io/name=todo-app
```

### Resource Issues
```bash
# Check resource quotas
kubectl describe quota -n <namespace>

# Check if pods are pending due to resource constraints
kubectl describe pods -l app=backend | grep -A 10 Conditions

# Check node capacity
kubectl describe nodes
```

## Security Commands

### RBAC Management
```bash
# Check ServiceAccounts
kubectl get serviceaccounts -l app.kubernetes.io/name=todo-app

# Check Roles
kubectl get roles -l app.kubernetes.io/name=todo-app

# Check RoleBindings
kubectl get rolebindings -l app.kubernetes.io/name=todo-app

# Check permissions for a service account
kubectl auth can-i --list --as=system:serviceaccount:<namespace>:todo-app-svc-account
```

### Secret Management
```bash
# Create a new secret (example)
kubectl create secret generic my-secret \
  --from-literal=key1=value1 \
  --from-literal=key2=value2

# Update a secret
kubectl create secret generic todo-app-secrets \
  --from-literal=SECRET_KEY=new-secret-value \
  --dry-run=client -o yaml | kubectl apply -f -

# Encode a value for secrets
echo -n 'my-secret-data' | base64
```

## Scaling Commands

### Horizontal Scaling
```bash
# Scale backend deployment
kubectl scale deployment/todo-app-backend --replicas=5

# Scale frontend deployment
kubectl scale deployment/todo-app-frontend --replicas=4

# Scale based on CPU utilization (requires metrics server)
kubectl autoscale deployment/todo-app-backend --cpu-percent=70 --min=2 --max=10

# Scale based on custom metrics
kubectl autoscale deployment/todo-app-backend --cpu-percent=50 --min=2 --max=10
```

### Vertical Scaling
```bash
# Update resource limits via Helm
helm upgrade todo-app charts/todo-app \
  --set backend.resources.limits.cpu=1 \
  --set backend.resources.limits.memory=1Gi \
  --set frontend.resources.limits.cpu=500m \
  --set frontend.resources.limits.memory=512Mi
```

## Cleanup Commands

### Complete Removal
```bash
# Uninstall Helm release
helm uninstall todo-app

# Force delete if stuck
kubectl delete helmrelease todo-app --force --grace-period=0

# Clean up any remaining resources
kubectl delete pvc -l app.kubernetes.io/name=todo-app
kubectl delete secret -l app.kubernetes.io/name=todo-app
kubectl delete configmap -l app.kubernetes.io/name=todo-app
```

## Quick Check Commands

### Health Check
```bash
# One-liner to check all app resources
kubectl get all,configmap,secret,pvc -l app.kubernetes.io/name=todo-app

# Check if all pods are ready
kubectl get pods -l app.kubernetes.io/name=todo-app -o jsonpath='{range .items[*]}{.metadata.name}{"\tReady:"}{.status.containerStatuses[*].ready}{"\n"}{end}'

# Check rollout status
kubectl rollout status deployment/todo-app-backend
kubectl rollout status deployment/todo-app-frontend
```

### Port Forwarding for Local Access
```bash
# Forward backend service to local port
kubectl port-forward service/todo-app-backend-svc 8000:8000

# Forward frontend service to local port
kubectl port-forward service/todo-app-frontend-svc 3000:3000

# Forward to specific pod
kubectl port-forward pod/todo-app-backend-xxxxx 8000:8000
```

This command reference guide provides all the essential commands needed to manage the Todo application on Kubernetes, from basic installation to advanced troubleshooting and scaling operations.