@echo off
title Low-Spec Toolkit - Windows Launcher
color 0B

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Switch to the folder where this .bat file is located
cd /d "%~dp0"

:: Verify sys-check.ps1 exists in the same directory
if not exist "sys-check.ps1" (
    color 0C
    echo [ERROR] Could not find sys-check.ps1 in:
    echo         "%~dp0"
    echo.
    echo Make sure run-windows.bat and sys-check.ps1 are in the same folder!
    echo.
    pause
    exit /b 1
)

:: Launch the PowerShell script safely with ExecutionPolicy Bypass
echo Launching sys-check.ps1...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sys-check.ps1"

echo.
pause
