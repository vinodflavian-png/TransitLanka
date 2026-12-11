$ErrorActionPreference = "Stop"
$RootDir = $PSScriptRoot

Write-Host "Launching TransitLanka Backend (port 8000) and Frontend (port 3000)..." -ForegroundColor Cyan

Start-Process powershell -ArgumentList "-NoExit", "-ExecutionPolicy", "Bypass", "-File", (Join-Path $RootDir "start-backend.ps1")
Start-Process powershell -ArgumentList "-NoExit", "-ExecutionPolicy", "Bypass", "-File", (Join-Path $RootDir "start-frontend.ps1")
