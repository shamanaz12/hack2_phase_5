# Todo App - Kubernetes Deployment Guide

```
╔════════════════════════════════════════════════════════════════════════════╗
║                           TODO APP DEPLOYMENT                              ║
║                                                                            ║
║  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐                   ║
║  │   DEVELOPER │    │   HELM      │    │ KUBERNETES  │                   ║
║  │             │    │   CHART     │    │   CLUSTER   │                   ║
║  │  Code       │───▶│             │───▶│             │                   ║
║  │  Changes    │    │  Templates  │    │  Deployed   │                   ║
║  │             │    │  & Values   │    │  Services   │                   ║
║  └─────────────┘    └─────────────┘    └─────────────┘                   ║
║                                                                            ║
║                    ┌─────────────────────────────┐                        ║
║                    │      RELEASE MANIFEST       │                        ║
║                    │                             │                        ║
║                    │ • Frontend Deployment       │                        ║
║                    │ • Backend Deployment        │                        ║
║                    │ • Services & Ingress        │                        ║
║                    │ • ConfigMaps & Secrets      │                        ║
║                    │ • RBAC & Network Policies   │                        ║
║                    │ • Monitoring & Logging      │                        ║
║                    └─────────────────────────────┘                        ║
╚════════════════════════════════════════════════════════════════════════════╝
```

This repository contains the Todo application deployed on Kubernetes using Helm charts. The application consists of a frontend (Next.js) and backend (FastAPI) service with comprehensive production-grade configurations.

## Table of Contents
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Security](#security)
- [Monitoring & Logging](#monitoring--logging)
- [Networking](#networking)
- [Troubleshooting](#troubleshooting)
- [Commands Reference](#commands-reference)

## Architecture

The Todo application consists of:

### High-Level Architecture
```
                    Internet
                       |
                 [Load Balancer/Ingress]
                       |
              +--------+--------+
              |                 |
       [Frontend Service]  [Backend Service]
            (Next.js)        (FastAPI)
              |                 |
              +--------+--------+
                       |
                [Database Service]
                   (PostgreSQL)
```

### Detailed Kubernetes Architecture
```
┌─────────────────────────────────────────────────────────────────────┐
│                        Kubernetes Cluster                           │
│                                                                     │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────────┐ │
│  │   Frontend      │  │    Backend      │  │     Database        │ │
│  │   (Next.js)     │  │    (FastAPI)    │  │   (PostgreSQL)      │ │
│  │                 │  │                 │  │                     │ │
│  │  Deployment     │  │  Deployment     │  │    Deployment       │ │
│  │  Service        │  │  Service        │  │    Service          │ │
│  │  Ingress        │  │  ConfigMap      │  │    PVC              │ │
│  │                 │  │  Secret         │  │    ConfigMap        │ │
│  └─────────────────┘  └─────────────────┘  │    Secret           │ │
│                                            │                     │ │
│  ┌─────────────────────────────────────────────────────────────────┤ │
│  │                    Supporting Services                          │ │
│  │                                                                 │ │
│  │  • ConfigMaps: Non-sensitive configuration                      │ │
│  │  • Secrets: Sensitive data (credentials, keys)                 │ │
│  │  • RBAC: ServiceAccounts, Roles, RoleBindings                  │ │
│  │  • NetworkPolicies: Traffic restrictions                       │ │
│  │  • Monitoring: ServiceMonitors, PrometheusRules                │ │
│  │  • Logging: Fluentd configuration                              │ │
│  └─────────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────────┘
```

### Component Interactions
```
┌─────────────┐      HTTP Requests      ┌─────────────┐
│   Client    │ ──────────────────────→ │  Frontend   │
│  (Browser)  │                         │  (Next.js)  │
└─────────────┘ ←────────────────────── └─────────────┘
                        API Calls              │
                                             │ HTTP Requests
                                             ▼
                                    ┌─────────────────┐
                                    │    Backend      │
                                    │    (FastAPI)    │
                                    └─────────────────┘
                                             │
                                             │ Database Queries
                                             ▼
                                    ┌─────────────────┐
                                    │    Database     │
                                    │  (PostgreSQL)   │
                                    └─────────────────┘
```

### Security Layers
```
┌─────────────────────────────────────────────────────────────────────┐
│                        Security Layers                              │
│                                                                     │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────────┐ │
│  │   Network       │  │     RBAC        │  │      Secrets        │ │
│  │   Policies      │  │   Controls      │  │    Management       │ │
│  │                 │  │                 │  │                     │ │
│  │ • Ingress/Egress│  │ • ServiceAccount│  │ • Encrypted Storage │ │
│  │ • Pod-to-Pod    │  │ • Role          │  │ • Base64 Encoding │ │
│  │ • Namespace     │  │ • RoleBinding   │  │ • Access Control  │ │
│  │   Restrictions  │  │                 │  │                     │ │
│  └─────────────────┘  └─────────────────┘  └─────────────────────┘ │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────────┐ │
│  │                   Monitoring & Logging                        │ │
│  │                                                                 │ │
│  │  • ServiceMonitors for metrics collection                       │ │
│  │  • Alerting rules for proactive monitoring                      │ │
│  │  • Centralized logging with Fluentd                             │ │
│  │  • Elasticsearch integration for log analysis                   │ │
│  └─────────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────────┘
```

### Services Overview
- **Frontend**: Next.js application serving the user interface
- **Backend**: FastAPI application providing REST API endpoints
- **Database**: PostgreSQL for data persistence (external or internal)
- **Supporting Services**: ConfigMaps, Secrets, RBAC, Network Policies, Monitoring, and Logging

## Prerequisites

- Kubernetes 1.19+
- Helm 3.0+
- kubectl
- Access to a container registry (if using custom images)

## Installation

### 1. Clone the repository
```bash
git clone <repository-url>
cd <repository-directory>
```

### 2. Navigate to the Helm chart directory
```bash
cd charts/todo-app
```

### 3. Install the chart
```bash
# With default values
helm install todo-app .

# With custom values
helm install todo-app . -f my-values.yaml

# With release name in specific namespace
helm install todo-app . --namespace todo-app --create-namespace
```

### 4. Verify the installation
```bash
# Check all resources
helm status todo-app

# Check pods
kubectl get pods

# Check services
kubectl get svc

# Check if using minikube
minikube service todo-app-frontend
```

## Configuration

### Default Configuration

The default configuration includes:
- 3 backend replicas
- 2 frontend replicas
- External database connection (Neon PostgreSQL)
- No internal database deployment
- No monitoring, logging, RBAC, or network policies enabled

### Custom Configuration

Create a `values.yaml` file to customize the deployment:

```yaml
# Example custom values
backend:
  replicaCount: 5
  resources:
    limits:
      cpu: "1"
      memory: 1Gi

frontend:
  replicaCount: 3
  resources:
    limits:
      cpu: 500m
      memory: 512Mi

database:
  enabled: true  # Enable internal PostgreSQL
  persistence:
    size: 10Gi

# Enable security features
rbac:
  enabled: true

networkPolicy:
  enabled: true

monitoring:
  enabled: true

logging:
  enabled: true
```

Then install with:
```bash
helm install todo-app . -f values.yaml
```

## Security

### Secrets Management
Sensitive data is stored in Kubernetes Secrets:
- Database URL
- JWT Secret Key
- Database credentials (when using internal DB)

### RBAC Configuration
When RBAC is enabled:
- ServiceAccount for the application
- Limited Role with specific permissions
- RoleBinding connecting the two

Enable RBAC by setting `rbac.enabled=true` in values.

### Network Policies
Traffic between services is restricted:
- Frontend can only communicate with backend
- Backend only accepts traffic from frontend
- External access only through ingress/load balancer

Enable network policies by setting `networkPolicy.enabled=true` in values.

## Monitoring & Logging

### Monitoring
Prometheus monitoring is available:
- ServiceMonitor for metrics discovery
- Predefined alerting rules
- Metrics endpoint on `/metrics`

Enable monitoring by setting `monitoring.enabled=true` in values.

### Logging
Centralized logging with Fluentd:
- Log collection from all containers
- Forwarding to Elasticsearch
- Structured log format

Enable logging by setting `logging.enabled=true` in values.

## Networking

### Services
- Backend service: ClusterIP on port 8000
- Frontend service: ClusterIP on port 3000
- Database service: ClusterIP on port 5432 (when internal DB enabled)

### Ingress
- Exposes the frontend application externally
- Path-based routing to the frontend service
- Host: `todo-app.local` (configurable)

## Helm Chart Structure

The Helm chart structure is organized as follows:

```
charts/
└── todo-app/
    ├── Chart.yaml          # Chart metadata
    ├── values.yaml         # Default configuration values
    ├── README.md           # Documentation
    ├── templates/          # Kubernetes manifest templates
    │   ├── _helpers.tpl    # Named template helpers
    │   ├── backend-deployment.yaml    # Backend deployment & service
    │   ├── frontend-deployment.yaml   # Frontend deployment & service
    │   ├── configmap.yaml             # Application configuration
    │   ├── secret.yaml                # Sensitive data storage
    │   ├── database.yaml              # Optional database deployment
    │   ├── monitoring.yaml            # Prometheus monitoring
    │   ├── logging.yaml               # Logging configuration
    │   ├── rbac.yaml                  # Role-based access control
    │   ├── networkpolicy.yaml         # Network security policies
    │   └── NOTES.txt                  # Installation notes
    └── .helmignore       # Files to ignore when packaging
```

## Troubleshooting

### Common Issues

1. **Pods stuck in Pending state**
   ```bash
   kubectl get pods
   kubectl describe pod <pod-name>
   ```
   
2. **Application not accessible**
   ```bash
   kubectl get svc
   kubectl logs deployment/todo-app-backend
   kubectl logs deployment/todo-app-frontend
   ```

3. **Database connection errors**
   ```bash
   kubectl logs deployment/todo-app-db  # If using internal DB
   kubectl get secrets
   ```

4. **Resource constraints**
   ```bash
   kubectl top nodes
   kubectl top pods
   ```

### Useful Commands

```bash
# Check all resources created by Helm
helm status todo-app

# Get all resources in namespace
kubectl get all

# Check logs of specific deployment
kubectl logs deployment/todo-app-backend
kubectl logs deployment/todo-app-frontend

# Port forward to access services locally
kubectl port-forward service/todo-app-backend-svc 8000:8000
kubectl port-forward service/todo-app-frontend-svc 3000:3000

# Execute commands inside pods
kubectl exec -it deployment/todo-app-backend -- /bin/sh

# Check configuration values
kubectl get configmap todo-app-config -o yaml
kubectl get secret todo-app-secrets -o yaml

# Scale deployments
kubectl scale deployment/todo-app-backend --replicas=5
kubectl scale deployment/todo-app-frontend --replicas=3

# Update deployment with new image
helm upgrade todo-app . --set backend.image.tag=new-tag

# Rollback to previous version
helm rollback todo-app

# Uninstall the release
helm uninstall todo-app
```

## Commands Reference

### Helm Commands
```bash
# Install the chart
helm install todo-app .

# Upgrade the release
helm upgrade todo-app .

# Check status
helm status todo-app

# List releases
helm list

# Uninstall
helm uninstall todo-app

# Template locally (dry run)
helm template todo-app . --debug

# Lint the chart
helm lint .

# Package the chart
helm package .
```

### Kubernetes Commands
```bash
# Get resources
kubectl get pods,services,deployments,ingress,configmaps,secrets

# Describe resources
kubectl describe deployment/todo-app-backend
kubectl describe service/todo-app-frontend-svc

# Check logs
kubectl logs -l app=backend
kubectl logs -l app=frontend

# Port forwarding
kubectl port-forward service/todo-app-frontend-svc 3000:3000

# Exec into container
kubectl exec -it deployment/todo-app-backend -- /bin/sh

# Apply custom configurations
kubectl apply -f custom-config.yaml

# Check events
kubectl get events --sort-by=.metadata.creationTimestamp
```

### Configuration Parameters

The following table lists the configurable parameters of the todo-app chart:

| Parameter | Description | Default |
|-----------|-------------|---------|
| `backend.replicaCount` | Number of backend replicas | `3` |
| `backend.image.repository` | Backend image repository | `"todo-backend"` |
| `backend.image.tag` | Backend image tag | `"v1"` |
| `backend.image.pullPolicy` | Backend image pull policy | `"IfNotPresent"` |
| `backend.service.type` | Backend service type | `"ClusterIP"` |
| `backend.service.port` | Backend service port | `8000` |
| `frontend.replicaCount` | Number of frontend replicas | `2` |
| `frontend.image.repository` | Frontend image repository | `"todo-frontend"` |
| `frontend.image.tag` | Frontend image tag | `"v1"` |
| `frontend.image.pullPolicy` | Frontend image pull policy | `"IfNotPresent"` |
| `frontend.service.type` | Frontend service type | `"ClusterIP"` |
| `frontend.service.port` | Frontend service port | `3000` |
| `secrets.secretKey` | Secret key for JWT signing | `""` |
| `secrets.databaseUrl` | Database URL (base64 encoded) | `""` |
| `secrets.jwtSecret` | JWT secret (base64 encoded) | `""` |
| `database.enabled` | Enable internal PostgreSQL deployment | `false` |
| `database.replicaCount` | Number of database replicas | `1` |
| `database.image.repository` | Database image repository | `"postgres"` |
| `database.image.tag` | Database image tag | `"15"` |
| `database.service.port` | Database service port | `5432` |
| `database.postgresDb` | PostgreSQL database name | `"todos"` |
| `database.persistence.enabled` | Enable database persistence | `true` |
| `database.persistence.storageClass` | Storage class for database | `""` |
| `database.persistence.accessMode` | Access mode for database PVC | `"ReadWriteOnce"` |
| `database.persistence.size` | Size of database PVC | `"5Gi"` |
| `monitoring.enabled` | Enable Prometheus monitoring | `false` |
| `logging.enabled` | Enable centralized logging | `false` |
| `logging.elasticsearch.host` | Elasticsearch host | `"elasticsearch"` |
| `logging.elasticsearch.port` | Elasticsearch port | `9200` |
| `rbac.enabled` | Enable RBAC policies | `false` |
| `networkPolicy.enabled` | Enable network policies | `false` |

## Updating the Application

### To update with new configuration:
```bash
helm upgrade todo-app . -f values.yaml
```

### To update with new image:
```bash
helm upgrade todo-app . --set backend.image.tag=new-version
helm upgrade todo-app . --set frontend.image.tag=new-version
```

### To rollback:
```bash
helm rollback todo-app
```

## Cleanup

To remove the application completely:

```bash
helm uninstall todo-app
```

This will remove all Kubernetes resources associated with the release.