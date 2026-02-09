#!/bin/bash

echo "==========================================="
echo "TODO APP KUBERNETES SETUP VERIFICATION"
echo "==========================================="
echo

echo "Checking if all required files are accessible in WSL..."
echo

# Check if the directory exists
if [ -d "/mnt/e/new_setup/sunday_hack-2/charts/todo-app" ]; then
    echo "✓ Helm chart directory found"
else
    echo "✗ Helm chart directory not found"
    exit 1
fi

# Check if the main chart files exist
if [ -f "/mnt/e/new_setup/sunday_hack-2/charts/todo-app/Chart.yaml" ]; then
    echo "✓ Chart.yaml found"
else
    echo "✗ Chart.yaml not found"
    exit 1
fi

if [ -f "/mnt/e/new_setup/sunday_hack-2/charts/todo-app/values.yaml" ]; then
    echo "✓ values.yaml found"
else
    echo "✗ values.yaml not found"
    exit 1
fi

# Check if templates directory exists and has files
if [ -d "/mnt/e/new_setup/sunday_hack-2/charts/todo-app/templates" ]; then
    template_count=$(ls /mnt/e/new_setup/sunday_hack-2/charts/todo-app/templates/*.yaml | wc -l)
    if [ $template_count -ge 8 ]; then
        echo "✓ Templates directory found with $template_count YAML files"
    else
        echo "✗ Templates directory has insufficient files"
        exit 1
    fi
else
    echo "✗ Templates directory not found"
    exit 1
fi

echo
echo "All required files are accessible in WSL!"
echo
echo "To install the Todo application, run:"
echo "  cd /mnt/e/new_setup/sunday_hack-2/"
echo "  helm install todo-app charts/todo-app/"
echo
echo "Prerequisites:"
echo "- Kubernetes cluster running (minikube, kind, etc.)"
echo "- Helm 3.x installed"
echo "- kubectl installed and configured"
echo
echo "For more information, see WSL_DEPLOYMENT.md in the project root."
echo