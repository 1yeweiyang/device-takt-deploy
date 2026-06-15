@echo off
echo ========================================
echo  Step 2 - Deploy to New Computer
echo ========================================
echo.
echo This will:
echo   1. Copy nginx to C:\nginx-deploy
echo   2. Start nginx on port 8080
echo.
pause

set "TARGET=C:\nginx-deploy"

if not exist "%TARGET%" mkdir "%TARGET%"

echo.
echo [Step 1/4] Copying files ...
xcopy /E /I /Y "%~dp0nginx" "%TARGET%\nginx\" > nul
echo [OK] Copied to %TARGET%\nginx

echo.
echo [Step 2/4] Creating required directories ...
if not exist "%TARGET%\nginx\logs" mkdir "%TARGET%\nginx\logs"
if not exist "%TARGET%\nginx\temp" mkdir "%TARGET%\nginx\temp"
echo [OK] logs and temp directories ready

echo.
echo [Step 3/4] Testing config ...
"%TARGET%\nginx\nginx.exe" -p "%TARGET%\nginx" -t
if errorlevel 1 (
    echo [ERROR] Config test failed! Check error.log
    pause
    exit /b 1
)

echo.
echo [Step 4/4] Starting nginx ...
start "" /b "%TARGET%\nginx\nginx.exe" -p "%TARGET%\nginx"
timeout /t 2 /nobreak > nul

tasklist | findstr /i "nginx.exe" > nul
if not errorlevel 1 (
    echo [OK] nginx is running!
) else (
    echo [ERROR] nginx failed to start. Check logs\error.log
    pause
    exit /b 1
)

echo.
echo ========================================
echo  ALL DONE!
echo  Visit: http://localhost:8080
echo  If not working: http://127.0.0.1:8080
echo ========================================
pause
