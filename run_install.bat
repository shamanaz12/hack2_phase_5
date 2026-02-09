@echo off
echo.
echo ########################################################################
echo #                    TODO APP INSTALLATION SCRIPT                       #
echo ########################################################################
echo.
echo This script will install the Todo application on Kubernetes using Helm.
echo.
echo NOTE: This script will run a PowerShell script that performs the installation.
echo.
echo Press Ctrl+C now if you want to cancel.
echo.
pause
echo.
echo Running PowerShell script to install Todo application...
echo.
powershell -ExecutionPolicy Bypass -File "E:\new_setup\sunday_hack-2\install_todo_app.ps1"
echo.
echo Installation script completed.
echo.
pause