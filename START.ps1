# Simple Start Script
Write-Host "Starting Frontend..." -ForegroundColor Cyan
Write-Host ""

# Kill processes on port 3000
Write-Host "Stopping processes on port 3000..." -ForegroundColor Yellow
try {
    $connections = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue
    if ($connections) {
        $processes = $connections | Select-Object -ExpandProperty OwningProcess -Unique
        foreach ($pid in $processes) {
            Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue
            Write-Host "  Stopped process $pid" -ForegroundColor Gray
        }
        Write-Host "  Done" -ForegroundColor Green
    } else {
        Write-Host "  No processes to stop" -ForegroundColor Gray
    }
} catch {
    Write-Host "  No processes found" -ForegroundColor Gray
}

Write-Host ""

# Clean cache
Write-Host "Cleaning cache..." -ForegroundColor Yellow
if (Test-Path "frontend\.next") {
    Remove-Item -Path "frontend\.next" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  Cache cleaned" -ForegroundColor Green
} else {
    Write-Host "  No cache to clean" -ForegroundColor Gray
}

Write-Host ""

# Check dependencies
Write-Host "Checking dependencies..." -ForegroundColor Yellow
if (Test-Path "frontend\node_modules") {
    Write-Host "  Dependencies OK" -ForegroundColor Green
} else {
    Write-Host "  Installing dependencies..." -ForegroundColor Yellow
    Set-Location frontend
    npm install
    Set-Location ..
    Write-Host "  Dependencies installed" -ForegroundColor Green
}

Write-Host ""
Write-Host "Starting server..." -ForegroundColor Green
Write-Host ""
Write-Host "URL: http://localhost:3000" -ForegroundColor Cyan
Write-Host "Login: admin@predictivemaintenance.com" -ForegroundColor Cyan
Write-Host "Password: admin123" -ForegroundColor Cyan
Write-Host ""
Write-Host "Wait for 'Ready' message, then open the URL above" -ForegroundColor Yellow
Write-Host ""

Set-Location frontend
npm run dev
