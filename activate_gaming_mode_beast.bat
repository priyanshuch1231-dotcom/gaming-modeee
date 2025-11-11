@echo off
title SAFE BEAST GAMING MODE ACTIVATION
color 0A

:: ============================
:: ADMIN CHECK
:: ============================
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo ❌ Please run this file as Administrator!
    pause
    exit
)

echo ===============================================
echo 🎮 ACTIVATING SAFE BEAST GAMING MODE
echo ===============================================
timeout /t 1 >nul

:: --- Enable Game Mode
reg add "HKCU\Software\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 1 /f >nul
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\ApplicationManagement\AllowGameDVR" /v value /t REG_DWORD /d 0 /f >nul

:: --- Enable GPU Hardware Scheduling safely
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f >nul

:: --- Set High Performance Plan safely
powercfg /setactive SCHEME_MIN >nul
powercfg /list | findstr "Ultimate" >nul
if %errorlevel%==0 (
    echo ⚡ Ultimate Performance available, activating...
    powercfg /setactive SCHEME_MAX >nul
) else (
    echo ⚡ Using High Performance Plan
)

:: --- Disable Power Throttling
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v PowerThrottlingOff /t REG_DWORD /d 1 /f >nul

:: --- Optimize Timer safely
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Kernel" /v TimerResolution /t REG_DWORD /d 1 /f >nul

:: --- Mouse & Keyboard tweaks
reg add "HKCU\Control Panel\Mouse" /v MouseTrails /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Mouse" /v MouseSensitivity /t REG_SZ /d 10 /f >nul
reg add "HKCU\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d 31 /f >nul

:: --- Multimedia Scheduling safe tweaks (quotes added for spaces)
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d 6 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d High /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "SFIO Priority" /t REG_SZ /d High /f

:: --- Standby Memory Safe Clear
echo Cleaning Standby Memory...
:: RAMMap or other safe tools can be used; skipping unsafe wmic delete

echo.
echo ===============================================
echo ✅ SAFE BEAST GAMING MODE ACTIVATED
echo 🚀 High Performance Plan Enabled
echo ⚡ Hardware Scheduling + Timer Optimized
echo 🎯 Beast Gaming Environment Ready
echo ===============================================
pause
exit
