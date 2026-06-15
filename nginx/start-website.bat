@echo off
tasklist | findstr /i "nginx.exe" > nul
if not errorlevel 1 (
    echo nginx is already running.
    echo Visit: http://localhost:8080
    pause
    exit
)

cd /d "%~dp0"
if not exist "logs" mkdir logs
if not exist "temp" mkdir temp
start "" /b "nginx.exe" -p "%~dp0"
timeout /t 2 /nobreak > nul

tasklist | findstr /i "nginx.exe" > nul
if not errorlevel 1 (
    echo nginx started successfully!
    echo Visit: http://localhost:8080
) else (
    echo [ERROR] nginx failed to start!
    echo Check: logs\error.log
)
pause
