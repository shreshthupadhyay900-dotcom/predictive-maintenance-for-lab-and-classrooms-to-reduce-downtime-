# Simple Frontend Startup Script
Write-Host "🚀 Starting Frontend..." -ForegroundColor Cyan
Write-Host ""

# Kill processes on port 3000
Write-Host "Stopping any existing processes on port 3000..." -ForegroundColor Yellow
try {
    $processes = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue | Select-Object -ExpandProperty OwningProcess -Unique
    if ($processes) {
        foreach ($pid in $processes) {
            Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue
            Write-Host "  Stopped process $pid" -ForegroundColor Gray
        }
    }
} catch {
    Write-Host "  No processes to stop" -ForegroundColor Gray
}

Write-Host ""
Write-Host "Starting development server..." -ForegroundColor Green
Write-Host ""
Write-Host "📍 Frontend will be available at: http://localhost:3000" -ForegroundColor Cyan
Write-Host "🔐 Login: admin@predictivemaintenance.com / admin123" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host ""

Set-Location frontend
npm run dev
