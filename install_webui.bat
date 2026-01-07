@echo off
echo ========================================
echo AUTOMATIC1111 WebUI Installation
echo GTX 1650 (4GB VRAM) Optimized
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.10.6 first - see INSTALL_GUIDE.md
    pause
    exit /b 1
)

REM Check if Git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git is not installed or not in PATH
    echo Please install Git first - see INSTALL_GUIDE.md
    pause
    exit /b 1
)

echo Python and Git detected successfully!
echo.

REM Clone AUTOMATIC1111 repository
if exist "stable-diffusion-webui" (
    echo WebUI directory already exists. Updating...
    cd stable-diffusion-webui
    git pull
    cd ..
) else (
    echo Cloning AUTOMATIC1111 WebUI repository...
    git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui.git
)

echo.
echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Download a SD 1.5 model (see INSTALL_GUIDE.md)
echo 2. Place the model in: stable-diffusion-webui\models\Stable-diffusion\
echo 3. Run launch_webui.bat to start the WebUI
echo.
pause
