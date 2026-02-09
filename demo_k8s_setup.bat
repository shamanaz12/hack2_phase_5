@echo off
echo.
echo ##############################################################################
echo #                       TODO APP KUBERNETES SETUP                            #
echo ##############################################################################
echo.
echo Welcome to the Todo App Kubernetes demonstration!
echo.
echo This script will show you the Kubernetes configurations we've created.
echo.
echo ##############################################################################
echo #                       FILE STRUCTURE OVERVIEW                              #
echo ##############################################################################
echo.
dir "E:\new_setup\sunday_hack-2\charts\todo-app" /s
echo.
echo ##############################################################################
echo #                    HELM CHART CONFIGURATION                              #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\Chart.yaml"
echo.
echo ##############################################################################
echo #                    VALUES CONFIGURATION                                  #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\values.yaml"
echo.
echo ##############################################################################
echo #                    FRONTEND DEPLOYMENT                                   #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\frontend-deployment.yaml"
echo.
echo ##############################################################################
echo #                    BACKEND DEPLOYMENT                                    #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\backend-deployment.yaml"
echo.
echo ##############################################################################
echo #                    CONFIGMAP CONFIGURATION                               #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\configmap.yaml"
echo.
echo ##############################################################################
echo #                    SECRETS CONFIGURATION                                 #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\secret.yaml"
echo.
echo ##############################################################################
echo #                    DATABASE CONFIGURATION                                #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\database.yaml"
echo.
echo ##############################################################################
echo #                    MONITORING CONFIGURATION                              #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\monitoring.yaml"
echo.
echo ##############################################################################
echo #                    LOGGING CONFIGURATION                                 #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\logging.yaml"
echo.
echo ##############################################################################
echo #                    RBAC CONFIGURATION                                    #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\rbac.yaml"
echo.
echo ##############################################################################
echo #                    NETWORK POLICY CONFIGURATION                          #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\charts\todo-app\templates\networkpolicy.yaml"
echo.
echo ##############################################################################
echo #                    README DOCUMENTATION                                  #
echo ##############################################################################
echo.
type "E:\new_setup\sunday_hack-2\README.md"
echo.
echo ##############################################################################
echo #                    DEMONSTRATION COMPLETE                                #
echo ##############################################################################
echo.
echo The Todo App Kubernetes setup has been successfully configured with:
echo.
echo 1. Frontend and Backend deployments with proper resource limits
echo 2. ConfigMaps for non-sensitive configuration
echo 3. Secrets for sensitive data (with base64 encoding)
echo 4. Optional internal database deployment with persistent storage
echo 5. RBAC configurations for security
echo 6. Network policies for traffic control
echo 7. Monitoring configurations for Prometheus
echo 8. Logging configurations with Fluentd
echo 9. Comprehensive documentation
echo.
echo To deploy this setup, run:
echo   helm install todo-app E:\new_setup\sunday_hack-2\charts\todo-app
echo.
echo Press any key to exit...
pause > nul