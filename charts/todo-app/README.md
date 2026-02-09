# Todo App Helm Chart

This Helm chart deploys the Todo application to Kubernetes, consisting of a frontend (Next.js) and backend (FastAPI) service.

## Prerequisites

- Kubernetes 1.19+
- Helm 3.0+

## Configuration

The following table lists the configurable parameters of the todo-app chart and their default values.

### General Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `backend.replicaCount` | Number of backend replicas | `3` |
| `backend.image.repository` | Backend image repository | `"todo-backend"` |
| `backend.image.tag` | Backend image tag | `"v1"` |
| `backend.image.pullPolicy` | Backend image pull policy | `"IfNotPresent"` |
| `backend.service.type` | Backend service type | `"ClusterIP"` |
| `backend.service.port` | Backend service port | `8000` |

| Parameter | Description | Default |
|-----------|-------------|---------|
| `frontend.replicaCount` | Number of frontend replicas | `2` |
| `frontend.image.repository` | Frontend image repository | `"todo-frontend"` |
| `frontend.image.tag` | Frontend image tag | `"v1"` |
| `frontend.image.pullPolicy` | Frontend image pull policy | `"IfNotPresent"` |
| `frontend.service.type` | Frontend service type | `"ClusterIP"` |
| `frontend.service.port` | Frontend service port | `3000` |

### Database Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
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

### Security Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `secrets.secretKey` | Secret key for JWT signing (base64 encoded) | `""` |
| `secrets.databaseUrl` | Database URL (base64 encoded) | `""` |
| `secrets.jwtSecret` | JWT secret (base64 encoded) | `""` |

### Monitoring and Logging

| Parameter | Description | Default |
|-----------|-------------|---------|
| `monitoring.enabled` | Enable Prometheus monitoring | `false` |
| `logging.enabled` | Enable centralized logging | `false` |
| `logging.elasticsearch.host` | Elasticsearch host | `"elasticsearch"` |
| `logging.elasticsearch.port` | Elasticsearch port | `9200` |

### Security Controls

| Parameter | Description | Default |
|-----------|-------------|---------|
| `rbac.enabled` | Enable RBAC policies | `false` |
| `networkPolicy.enabled` | Enable network policies | `false` |

## Installing the Chart

To install the chart with the release name `my-release`:

```bash
helm install my-release .
```

## Upgrading the Chart

```bash
helm upgrade my-release .
```

## Uninstalling the Chart

```bash
helm delete my-release
```

## Customizing the Installation

You can override the default values by providing a custom `values.yaml` file:

```bash
helm install my-release -f values.yaml .
```

## Notes

1. When `database.enabled` is set to `false` (default), the application expects an external database connection via the `database.url` value.
2. Secrets should be provided as base64-encoded values.
3. For production deployments, ensure that security controls (`rbac.enabled` and `networkPolicy.enabled`) are enabled.