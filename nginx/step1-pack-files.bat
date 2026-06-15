@echo off
echo ========================================
echo  Step 1 - Pack files to copy
echo  Run this on the ORIGINAL computer
echo ========================================
echo.
echo This script packs the website files into a zip for copying.
echo.
echo Press any key to start packing...
pause > nul
echo.
cd /d %~dp0
cd ..
if not exist deploy-packages mkdir deploy-packages
echo Packing...
powershell -Command "Compress-Archive -Path '..\..\dist\web\*' -DestinationPath 'deploy-packages\web-package.zip' -Force"
echo.
echo Done! File saved to: deploy-packages\web-package.zip
echo.
echo Now copy the entire "nginx-deploy-package" folder to the new computer,
echo then run "step2-deploy.bat" on the new computer.
echo.
pause
