@echo off
setlocal

echo Starting Nginx...
powershell -ExecutionPolicy Bypass -File "%~dp0start-nginx.ps1"

set "URL=http://localhost:8089"
echo.
echo Nginx is running at: %URL%
echo %date% %time% - Nginx is running at: %URL%>>"%~dp0start-nginx.log"
echo.
pause

endlocal
