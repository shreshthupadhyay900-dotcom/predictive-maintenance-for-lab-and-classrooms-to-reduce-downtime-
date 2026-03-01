# Complete Fix Script - Fixes Everything
Write-Host "🔧 Complete Frontend Fix" -ForegroundColor Cyan
Write-Host "This will fix all common issues" -ForegroundColor Gray
Write-Host ""

# Step 1: Kill all node processes
Write-Host "Step 1: Stopping all Node.js processes..." -ForegroundColor Yellow
try {
    Get-Process node -ErrorAction SilentlyContinue | Stop-Process -Force
    Write-Host "  ✅ All Node.js processes stopped" -ForegroundColor Green
} catch {
    Write-Host "  ℹ️  No Node.js processes running" -ForegroundColor Gray
}
Write-Host ""

# Step 2: Clean build cache
Write-Host "Step 2: Cleaning build cache..." -ForegroundColor Yellow
if (Test-Path "frontend\.next") {
    Remove-Item -Path "frontend\.next" -Recurse -Force
    Write-Host "  ✅ Build cache deleted" -ForegroundColor Green
} else {
    Write-Host "  ℹ️  No build cache found" -ForegroundColor Gray
}

if (Test-Path "frontend\node_modules\.cache") {
    Remove-Item -Path "frontend\node_modules\.cache" -Recurse -Force
    Write-Host "  ✅ Node cache deleted" -ForegroundColor Green
}
Write-Host ""

# Step 3: Check dependencies
Write-Host "Step 3: Checking dependencies..." -ForegroundColor Yellow
if (-not (Test-Path "frontend\node_modules")) {
    Write-Host "  ⚠️  Dependencies not found. Installing..." -ForegroundColor Yellow
    Set-Location frontend
    npm install
    Set-Location ..
    Write-Host "  ✅ Dependencies installed" -ForegroundColor Green
} else {
    Write-Host "  ✅ Dependencies found" -ForegroundColor Green
}
Write-Host ""

# Step 4: Wait a moment
Write-Host "Step 4: Waiting for system to settle..." -ForegroundColor Yellow
Start-Sleep -Seconds 2
Write-Host "  ✅ Ready" -ForegroundColor Green
Write-Host ""

# Step 5: Start frontend
Write-Host "Step 5: Starting frontend..." -ForegroundColor Yellow
Write-Host ""
Write-Host "═══════════════════════════════════════" -ForegroundColor Cyan
Write-Host "📍 Frontend URL: http://localhost:3000" -ForegroundColor White
Write-Host "🔐 Login: admin@predictivemaintenance.com" -ForegroundColor White
Write-Host "🔑 Password: admin123" -ForegroundColor White
Write-Host "═══════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "⏳ Wait for 'Ready' message..." -ForegroundColor Yellow
Write-Host "🌐 Then open: http://localhost:3000" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop" -ForegroundColor Gray
Write-Host ""

Set-Location frontend
npm run dev
