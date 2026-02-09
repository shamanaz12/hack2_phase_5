# Todo App - Cleanup and Reinstall Guide

## Expert Guide for Managing Helm Releases

As a Kubernetes expert, here are the recommended steps for cleaning up and reinstalling the Todo application:

## 1. Check Current State
First, check if there's an existing release:
```bash
helm list
```

Check the status of any existing todo-app release:
```bash
helm status todo-app
```

## 2. Clean Up Existing Release (If Present)
Uninstall any existing todo-app release:
```bash
helm uninstall todo-app
```

Wait for all resources to be deleted:
```bash
kubectl get all -l app.kubernetes.io/name=todo-app
```

## 3. Verify Cleanup
Confirm that all resources have been removed:
```bash
kubectl get all,configmap,secret,pvc -l app.kubernetes.io/name=todo-app
```

## 4. Fresh Installation
Install the Todo application fresh:
```bash
helm install todo-app /mnt/e/new_setup/sunday_hack-2/charts/todo-app/
```

## 5. Verify New Installation
Check the status of the new release:
```bash
helm status todo-app
```

Check that all resources are running:
```bash
kubectl get all -l app.kubernetes.io/name=todo-app
```

## 6. Check Pod Status
Verify that all pods are running successfully:
```bash
kubectl get pods -l app.kubernetes.io/name=todo-app
```

## 7. Check Pod Logs
Review logs to ensure proper startup:
```bash
kubectl logs -l app=backend
kubectl logs -l app=frontend
```

## Expert Tips for Troubleshooting

### If Helm Release is Stuck in Uninstalling State:
```bash
# Force delete the release
helm uninstall todo-app --no-hooks

# If still stuck, manually delete the Helm release secret
kubectl delete secret -l owner="helm",status="deployed",name="todo-app"
```

### If Pods Are Not Starting:
```bash
# Check events for issues
kubectl get events --sort-by='.metadata.creationTimestamp' | grep todo-app

# Describe problematic pods
kubectl describe pods -l app.kubernetes.io/name=todo-app
```

### If Services Are Not Accessible:
```bash
# Check service configuration
kubectl describe svc -l app.kubernetes.io/name=todo-app

# Test connectivity between services
kubectl run tmp-shell --rm -i --tty --image nicolaka/netshoot -- bash
# Inside the pod: curl todo-app-backend-svc:8000/health
```

## Advanced Reinstall Options

### Reinstall with Custom Values:
```bash
helm install todo-app /mnt/e/new_setup/sunday_hack-2/charts/todo-app/ -f custom-values.yaml
```

### Reinstall with Override Values:
```bash
helm install todo-app /mnt/e/new_setup/sunday_hack-2/charts/todo-app/ \
  --set backend.replicaCount=2 \
  --set frontend.replicaCount=2
```

### Dry Run Before Reinstalling:
```bash
helm install todo-app /mnt/e/new_setup/sunday_hack-2/charts/todo-app/ --dry-run
```

## Rollback Strategy (If Needed)

If you have previous releases and need to rollback:
```bash
# List release revisions
helm history todo-app

# Rollback to previous revision
helm rollback todo-app
```

## Complete Reset (Nuclear Option)

If you need to completely reset everything:
```bash
# Uninstall the release
helm uninstall todo-app

# Delete any remaining resources
kubectl delete all,configmap,secret,pvc,ingress,networkpolicy,role,rolebinding,serviceaccount -l app.kubernetes.io/name=todo-app

# Verify nothing remains
kubectl get all,configmap,secret,pvc -l app.kubernetes.io/name=todo-app

# Reinstall fresh
helm install todo-app /mnt/e/new_setup/sunday_hack-2/charts/todo-app/
```

Following these expert steps will ensure a clean installation of the Todo application with all features properly configured.