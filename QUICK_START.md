# Quick Start Guide - Todo App on Kubernetes

This guide provides step-by-step instructions to quickly deploy the Todo application on Kubernetes.

## Prerequisites

Before you begin, ensure you have:

- Kubernetes cluster (v1.19+)
- Helm 3.0+
- kubectl
- Access to container images (todo-frontend:v1, todo-backend:v1)

## Step 1: Download the Helm Chart

Clone the repository or download the Helm chart:

```bash
git clone <repository-url>
cd <repository-directory>/charts/todo-app
```

## Step 2: Customize Configuration (Optional)

Create a `custom-values.yaml` file to override default settings:

```yaml
# custom-values.yaml
backend:
  replicaCount: 3
  image:
    repository: your-registry/todo-backend
    tag: latest

frontend:
  replicaCount: 2
  image:
    repository: your-registry/todo-frontend
    tag: latest

# Enable security features
rbac:
  enabled: true

networkPolicy:
  enabled: true

# Configure secrets
secrets:
  secretKey: <base64-encoded-secret-key>
  databaseUrl: <base64-encoded-database-url>
```

## Step 3: Deploy the Application

Install the chart with default values:

```bash
helm install todo-app .
```

Or install with custom values:

```bash
helm install todo-app . -f custom-values.yaml
```

For a specific namespace:

```bash
helm install todo-app . --namespace todo-app --create-namespace
```

## Step 4: Verify the Deployment

Check the status of your release:

```bash
helm status todo-app
```

View all deployed resources:

```bash
kubectl get all -l app.kubernetes.io/name=todo-app
```

Check if pods are running:

```bash
kubectl get pods -l app.kubernetes.io/name=todo-app
```

## Step 5: Access the Application

If using minikube:

```bash
minikube service todo-app-frontend
```

For LoadBalancer services, get the external IP:

```bash
kubectl get svc todo-app-frontend-svc
```

For local access, use port forwarding:

```bash
kubectl port-forward service/todo-app-frontend-svc 3000:3000
```

Then access the application at `http://localhost:3000`

## Common Operations

### Update the Application

Update with new configuration:

```bash
helm upgrade todo-app . -f custom-values.yaml
```

Update with new image:

```bash
helm upgrade todo-app . --set backend.image.tag=new-version
```

### Scale the Application

Scale backend replicas:

```bash
kubectl scale deployment/todo-app-backend --replicas=5
```

Scale frontend replicas:

```bash
kubectl scale deployment/todo-app-frontend --replicas=4
```

### Check Logs

View backend logs:

```bash
kubectl logs -l app=backend -f
```

View frontend logs:

```bash
kubectl logs -l app=frontend -f
```

### View Configuration

Check ConfigMap values:

```bash
kubectl get configmap todo-app-config -o yaml
```

Check Secret values:

```bash
kubectl get secret todo-app-secrets -o yaml
```

## Troubleshooting

### Pods Not Starting

Check pod status:

```bash
kubectl get pods
```

Describe problematic pod:

```bash
kubectl describe pod <pod-name>
```

### Application Not Accessible

Check services:

```bash
kubectl get svc
```

Check ingress (if applicable):

```bash
kubectl get ingress
```

### Resource Constraints

Check node resources:

```bash
kubectl top nodes
kubectl top pods
```

### Configuration Issues

Verify configuration:

```bash
kubectl get configmap todo-app-config -o yaml
kubectl get secret todo-app-secrets -o yaml
```

## Uninstall

Remove the application:

```bash
helm uninstall todo-app
```

## Advanced Configuration

### Enable Internal Database

To deploy with an internal PostgreSQL database:

```bash
helm install todo-app . --set database.enabled=true
```

### Enable Monitoring

To enable Prometheus monitoring:

```bash
helm install todo-app . --set monitoring.enabled=true
```

### Enable Logging

To enable centralized logging:

```bash
helm install todo-app . --set logging.enabled=true
```

### Enable All Security Features

To enable all security features:

```bash
helm install todo-app . \
  --set rbac.enabled=true \
  --set networkPolicy.enabled=true
```

## Next Steps

1. Configure your domain and SSL certificates
2. Set up CI/CD pipeline for automated deployments
3. Configure backup strategies for persistent data
4. Set up monitoring dashboards
5. Implement proper logging and alerting

Your Todo application is now successfully deployed on Kubernetes!