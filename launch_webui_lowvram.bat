@echo off
echo ========================================
echo Launching AUTOMATIC1111 WebUI
echo GTX 1650 - LOW VRAM MODE (Fallback)
echo ========================================
echo.
echo WARNING: This mode is SLOWER but more stable
echo Only use if launch_webui.bat gives VRAM errors
echo.
echo Flags Active:
echo   --lowvram (Maximum VRAM optimization)
echo   --xformers (Memory efficient attention)
echo   --opt-split-attention (Split attention)
echo   --disable-nan-check (Performance boost)
echo.

cd stable-diffusion-webui

REM Fallback for severe VRAM issues
set COMMANDLINE_ARGS=--lowvram --xformers --opt-split-attention --disable-nan-check

webui-user.bat
