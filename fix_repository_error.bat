@echo off
echo ========================================
echo FIX: Stability-AI Repository Error
echo ========================================
echo.
echo This script will fix the repository URL issue.
echo.

REM Check if Git is installed and accessible
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git is not accessible yet.
    echo.
    echo SOLUTION: You need to restart your computer after installing Git.
    echo.
    echo After restart:
    echo 1. Run this script again: fix_repository_error.bat
    echo 2. OR manually run: install_webui.bat
    echo.
    pause
    exit /b 1
)

echo Git detected successfully!
echo.

REM Navigate to WebUI directory
cd /d "D:\IMAGE BOT\stable-diffusion-webui"

if not exist "D:\IMAGE BOT\stable-diffusion-webui" (
    echo ERROR: WebUI directory not found.
    echo Please run install_webui.bat first.
    pause
    exit /b 1
)

echo Updating AUTOMATIC1111 WebUI to latest version...
echo This will fix the repository URL issue.
echo.

git pull

if errorlevel 1 (
    echo.
    echo Update failed. Trying alternative fix...
    echo.
    echo Removing failed repository folder...
    if exist "repositories\stable-diffusion-stability-ai" (
        rd /s /q "repositories\stable-diffusion-stability-ai"
        echo Removed failed repository.
    )
    echo.
    echo Please run launch_webui.bat again.
) else (
    echo.
    echo ========================================
    echo Update Successful!
    echo ========================================
    echo.
    echo The repository issue should now be fixed.
    echo.
    echo Next step: Run launch_webui.bat
)

echo.
pause
