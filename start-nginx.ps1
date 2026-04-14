$ErrorActionPreference = 'Stop'

$confPath = Resolve-Path "$PSScriptRoot\\nginx.dev.conf"
$candidates = @(
  "$PSScriptRoot\\nginx\\nginx.exe",
  "C:\\nginx\\nginx.exe",
  "C:\\Program Files\\nginx\\nginx.exe",
  "C:\\Program Files (x86)\\nginx\\nginx.exe"
)

$nginx = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $nginx) {
  Write-Host "nginx.exe not found. Install Nginx and place it in one of these paths:" -ForegroundColor Yellow
  $candidates | ForEach-Object { Write-Host "  - $_" }
  Write-Host "Download page: https://nginx.org/en/download.html" -ForegroundColor Yellow
  exit 1
}

$nginxDir = Split-Path $nginx -Parent
$logsDir = Join-Path $nginxDir "logs"
New-Item -ItemType Directory -Force -Path $logsDir | Out-Null

# Start Nginx in background with proper argument list
Start-Process -FilePath $nginx -ArgumentList @('-p', $nginxDir, '-c', $confPath) -WindowStyle Hidden
Write-Host "Nginx started with config: $confPath" -ForegroundColor Green
