Write-Host "=========================================" -ForegroundColor Green
Write-Host "TODO APP KUBERNETES INSTALLATION SCRIPT" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""

Write-Host "This script will install the Todo application on Kubernetes using Helm." -ForegroundColor Yellow
Write-Host ""

# Check if Helm is available
Write-Host "Checking if Helm is available..." -ForegroundColor Cyan
$helmCheck = Get-Command helm -ErrorAction SilentlyContinue
if ($null -eq $helmCheck) {
    Write-Host "ERROR: Helm is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Helm before proceeding." -ForegroundColor Red
    Pause
    exit 1
}

Write-Host "✓ Helm is available" -ForegroundColor Green

# Check if kubectl is available
Write-Host "Checking if kubectl is available..." -ForegroundColor Cyan
$kubectlCheck = Get-Command kubectl -ErrorAction SilentlyContinue
if ($null -eq $kubectlCheck) {
    Write-Host "ERROR: kubectl is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install kubectl before proceeding." -ForegroundColor Red
    Pause
    exit 1
}

Write-Host "✓ kubectl is available" -ForegroundColor Green

# Check if Kubernetes cluster is accessible
Write-Host "Checking Kubernetes cluster connectivity..." -ForegroundColor Cyan
try {
    $clusterInfo = kubectl cluster-info 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Connected to Kubernetes cluster" -ForegroundColor Green
    } else {
        Write-Host "ERROR: Cannot connect to Kubernetes cluster" -ForegroundColor Red
        Write-Host "Please ensure your Kubernetes cluster is running and kubectl is configured." -ForegroundColor Red
        Pause
        exit 1
    }
} catch {
    Write-Host "ERROR: Cannot connect to Kubernetes cluster" -ForegroundColor Red
    Write-Host "Please ensure your Kubernetes cluster is running and kubectl is configured." -ForegroundColor Red
    Pause
    exit 1
}

# Show Helm chart info
Write-Host "`nHelm chart information:" -ForegroundColor Cyan
Write-Host "Chart location: E:\new_setup\sunday_hack-2\charts\todo-app" -ForegroundColor White

# Show what will be installed
Write-Host "`nThe following will be installed:" -ForegroundColor Cyan
Write-Host "- Backend deployment (FastAPI)" -ForegroundColor White
Write-Host "- Frontend deployment (Next.js)" -ForegroundColor White
Write-Host "- Services for both backend and frontend" -ForegroundColor White
Write-Host "- ConfigMap for configuration" -ForegroundColor White
Write-Host "- Secrets for sensitive data" -ForegroundColor White
Write-Host "- Optional database deployment (disabled by default)" -ForegroundColor White
Write-Host "- Optional monitoring and logging (disabled by default)" -ForegroundColor White
Write-Host "- Optional RBAC and Network Policies (disabled by default)" -ForegroundColor White

Write-Host "`nStarting installation..." -ForegroundColor Yellow
Write-Host "Running: helm install todo-app E:\new_setup\sunday_hack-2\charts\todo-app" -ForegroundColor Magenta

# Execute the Helm install command
helm install todo-app "E:\new_setup\sunday_hack-2\charts\todo-app"

# Check the exit code
if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✓ Todo application installed successfully!" -ForegroundColor Green
    Write-Host "`nTo check the status of your installation, run:" -ForegroundColor White
    Write-Host "  helm status todo-app" -ForegroundColor Cyan
    Write-Host "`nTo see all resources created, run:" -ForegroundColor White
    Write-Host "  kubectl get all -l app.kubernetes.io/name=todo-app" -ForegroundColor Cyan
} else {
    Write-Host "`n✗ Installation failed with exit code: $LASTEXITCODE" -ForegroundColor Red
    Write-Host "Please check the error message above for details." -ForegroundColor Red
}

Write-Host "`nPress any key to continue..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")