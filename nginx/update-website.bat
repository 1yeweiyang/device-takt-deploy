@echo off
echo ========================================
echo  Update Website Content
echo ========================================
echo.
echo This will update the website files from a zip package.
echo.
echo Steps:
echo   1. Stop nginx first (run stop-website.bat)
echo   2. Place your web-package.zip next to this file
echo   3. Run this script
echo.
pause

cd /d "%~dp0"

if not exist "web-package.zip" (
    echo [ERROR] web-package.zip not found!
    echo Place the new website zip next to this file and name it "web-package.zip"
    pause
    exit /b 1
)

echo.
echo Backing up old website...
if exist "html\device-takt.bak" rmdir /s /q "html\device-takt.bak"
rename "html\device-takt" "device-takt.bak"

echo.
echo Extracting new website...
powershell -Command "Expand-Archive -Path 'web-package.zip' -DestinationPath 'html\device-takt' -Force"

if exist "html\device-takt\index.html" (
    echo [OK] Website updated!
    rmdir /s /q "html\device-takt.bak"
) else (
    echo [ERROR] Update failed! Restoring backup...
    rmdir /s /q "html\device-takt"
    rename "html\device-takt.bak" "device-takt"
)

echo.
echo Run start-website.bat to restart nginx.
echo.
pause
