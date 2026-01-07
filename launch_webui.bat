@echo off
echo ========================================
echo Launching AUTOMATIC1111 WebUI
echo GTX 1650 (4GB VRAM) - Optimized Settings
echo ========================================
echo.
echo Flags Active:
echo   --medvram (Optimized VRAM usage)
echo   --xformers (Memory efficient attention)
echo   --opt-split-attention (Split attention for low VRAM)
echo   --disable-nan-check (Performance boost)
echo.
echo GPU will reach 100%% usage - this is NORMAL
echo Close browsers and background apps for best performance
echo.

cd stable-diffusion-webui

REM GTX 1650 optimized launch flags
set COMMANDLINE_ARGS=--medvram --xformers --opt-split-attention --disable-nan-check

REM If you get VRAM errors, uncomment the line below (remove REM)
REM set COMMANDLINE_ARGS=--lowvram --xformers --opt-split-attention --disable-nan-check

webui-user.bat
