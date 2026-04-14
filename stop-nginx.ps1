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
  Write-Host "nginx.exe not found. Nothing to stop." -ForegroundColor Yellow
  exit 1
}

$nginxDir = Split-Path $nginx -Parent
$pidFile = Join-Path $nginxDir "logs\\nginx.pid"
if (Test-Path $pidFile) {
  & $nginx -p $nginxDir -c $confPath -s quit
  Start-Sleep -Milliseconds 300
}

$procs = Get-Process nginx -ErrorAction SilentlyContinue
if ($procs) {
  $procs | Stop-Process -Force
  Write-Host "Nginx force stopped." -ForegroundColor Yellow
} else {
  Write-Host "Nginx stopped." -ForegroundColor Green
}
