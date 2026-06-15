@echo off
echo ========================================
echo  Install nginx as auto-start service
echo ========================================
echo.
echo This will configure nginx to start automatically when Windows boots.
echo.
echo NOTE: Please right-click and "Run as administrator"
echo.
pause

cd /d "%~dp0"

echo.
echo [1/2] Removing old task (if exists)...
schtasks /delete /tn "DeviceTaktNginx" /f 2>nul

echo.
echo [2/2] Creating scheduled task...
schtasks /create /tn "DeviceTaktNginx" /tr "\"%~dp0nginx.exe\" -p \"%~dp0\"" /sc onstart /ru SYSTEM /f
if errorlevel 1 (
    echo [ERROR] Failed! Did you run as Administrator?
) else (
    echo [OK] nginx will auto-start on boot.
)
echo.
pause
