@echo off
setlocal

echo Stopping Nginx...
powershell -ExecutionPolicy Bypass -File "%~dp0stop-nginx.ps1"
echo.
pause

endlocal
