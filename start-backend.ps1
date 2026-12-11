$ErrorActionPreference = "Stop"
$BackendDir = Join-Path $PSScriptRoot "backend"
Set-Location $BackendDir

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "Created backend\.env from .env.example. Update DATABASE_URL and GEMINI_API_KEY before production use." -ForegroundColor Yellow
}

if (-not (Test-Path ".venv")) {
    Write-Host "Creating Python virtual environment..." -ForegroundColor Cyan
    python -m venv .venv
}

$VenvPython = Join-Path $BackendDir ".venv\Scripts\python.exe"
$depsOk = $true
try {
    & $VenvPython -c "import fastapi, sqlalchemy, pymysql" 2>$null
    if ($LASTEXITCODE -ne 0) { $depsOk = $false }
} catch {
    $depsOk = $false
}
if (-not $depsOk) {
    Write-Host "Installing FastAPI backend dependencies..." -ForegroundColor Cyan
    & $VenvPython -m pip install -r requirements.txt --no-binary sqlalchemy
}

Write-Host "Starting TransitLanka FastAPI server on http://localhost:8000 ..." -ForegroundColor Green
& $VenvPython -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
