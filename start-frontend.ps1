$ErrorActionPreference = "Stop"
$ToolsNode = Join-Path $PSScriptRoot ".tools\nodejs"
if (Test-Path (Join-Path $ToolsNode "node.exe")) {
    $env:PATH = "$ToolsNode;$env:PATH"
}
$FrontendDir = Join-Path $PSScriptRoot "frontend"
Set-Location $FrontendDir

if (-not (Test-Path ".env.local")) {
    Copy-Item ".env.local.example" ".env.local"
    Write-Host "Created frontend\.env.local from .env.local.example." -ForegroundColor Yellow
}

if (-not (Test-Path "node_modules")) {
    Write-Host "Installing Next.js frontend dependencies..." -ForegroundColor Cyan
    npm install
}

Write-Host "Starting TransitLanka Next.js frontend on http://localhost:3000 ..." -ForegroundColor Green
npm run dev
