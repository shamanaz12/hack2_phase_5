@echo off
echo Kubernetes Configuration Files Created:
echo =====================================
echo.
echo 1. Backend Deployment:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\backend-deployment.yaml"
echo.
echo 2. Frontend Deployment:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\frontend-deployment.yaml"
echo.
echo 3. ConfigMap:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\configmap.yaml"
echo.
echo 4. Secrets:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\secret.yaml"
echo.
echo 5. Database Configuration:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\database.yaml"
echo.
echo 6. Monitoring Configuration:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\monitoring.yaml"
echo.
echo 7. Logging Configuration:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\logging.yaml"
echo.
echo 8. RBAC Configuration:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\rbac.yaml"
echo.
echo 9. Network Policy Configuration:
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\networkpolicy.yaml"
echo.
echo 10. Values Configuration:
type "E:\new_setup\sunday_hack-2\charts\todo-app\values.yaml"
echo.
echo All Kubernetes configurations have been successfully created!
pause