@echo off
echo Starting My Butler Deployment...
PowerShell -ExecutionPolicy Bypass -File ".\deploy_gcp.ps1"
if %errorlevel% neq 0 (
    echo.
    echo Deployment failed or script had errors.
    pause
) else (
    echo.
    echo Deployment script finished.
    pause
)
