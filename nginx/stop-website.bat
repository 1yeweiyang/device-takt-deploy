@echo off
tasklist | findstr /i "nginx.exe" > nul
if errorlevel 1 (
    echo nginx is not running.
    pause
    exit
)

"%~dp0nginx.exe" -p "%~dp0" -s stop
timeout /t 1 /nobreak > nul

tasklist | findstr /i "nginx.exe" > nul
if errorlevel 1 (
    echo nginx stopped.
) else (
    echo [WARN] nginx may still be running.
)
pause
