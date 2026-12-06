# Start the MySQL 8.0 service before launching the backend.
# Run PowerShell as Administrator from the repository root:
#   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
#   .\scripts\start_mysql.ps1

Write-Host "Starting MySQL 8.0 service..." -ForegroundColor Cyan
Start-Service MYSQL80
Start-Sleep -Seconds 2
$svc = Get-Service MYSQL80
Write-Host "MySQL status: $($svc.Status)" -ForegroundColor Green
