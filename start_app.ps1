# Windows Startup Script for AI Code Clone Detection System
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

Write-Host "Starting FastAPI Backend on http://127.0.0.1:8000 ..." -ForegroundColor Cyan
$backend = Start-Process -FilePath "$Root\.venv\Scripts\python.exe" `
    -ArgumentList "-m uvicorn backend.main:app --host 127.0.0.1 --port 8000" `
    -PassThru -NoNewWindow

$nodeDir = "$Root\.tools\node\node-v22.14.0-win-x64"
if (Test-Path $nodeDir) {
    $env:PATH = "$nodeDir;$env:PATH"
}

Write-Host "Starting React Frontend on http://127.0.0.1:5173 ..." -ForegroundColor Cyan
Set-Location "$Root\frontend"
try {
    & npm.cmd run dev
} finally {
    if ($backend -and !$backend.HasExited) {
        Stop-Process -Id $backend.Id -Force
    }
}
