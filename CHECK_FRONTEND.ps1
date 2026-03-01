# Frontend Diagnostic Script
Write-Host "🔍 Checking Frontend Setup..." -ForegroundColor Cyan
Write-Host ""

# Check Node.js
Write-Host "1. Checking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "   ✅ Node.js installed: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Node.js not found!" -ForegroundColor Red
    Write-Host "   Install from: https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Check if frontend directory exists
Write-Host "2. Checking frontend directory..." -ForegroundColor Yellow
if (Test-Path "frontend") {
    Write-Host "   ✅ Frontend directory exists" -ForegroundColor Green
} else {
    Write-Host "   ❌ Frontend directory not found!" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check if node_modules exists
Write-Host "3. Checking dependencies..." -ForegroundColor Yellow
if (Test-Path "frontend\node_modules") {
    Write-Host "   ✅ Dependencies installed" -ForegroundColor Green
} else {
    Write-Host "   ⚠️  Dependencies not installed" -ForegroundColor Yellow
    Write-Host "   Installing now..." -ForegroundColor Gray
    Set-Location frontend
    npm install
    Set-Location ..
    Write-Host "   ✅ Dependencies installed" -ForegroundColor Green
}

Write-Host ""

# Check if .next exists (build cache)
Write-Host "4. Checking build cache..." -ForegroundColor Yellow
if (Test-Path "frontend\.next") {
    Write-Host "   ℹ️  Build cache exists (cleaning...)" -ForegroundColor Gray
    Remove-Item -Path "frontend\.next" -Recurse -Force
    Write-Host "   ✅ Build cache cleaned" -ForegroundColor Green
} else {
    Write-Host "   ✅ No build cache (fresh start)" -ForegroundColor Green
}

Write-Host ""

# Check if port 3000 is in use
Write-Host "5. Checking port 3000..." -ForegroundColor Yellow
$port3000 = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue
if ($port3000) {
    Write-Host "   ⚠️  Port 3000 is in use" -ForegroundColor Yellow
    Write-Host "   Stopping processes..." -ForegroundColor Gray
    $processes = $port3000 | Select-Object -ExpandProperty OwningProcess -Unique
    foreach ($pid in $processes) {
        Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue
        Write-Host "   Stopped process $pid" -ForegroundColor Gray
    }
    Write-Host "   ✅ Port 3000 is now free" -ForegroundColor Green
} else {
    Write-Host "   ✅ Port 3000 is free" -ForegroundColor Green
}

Write-Host ""

# Check key files
Write-Host "6. Checking key files..." -ForegroundColor Yellow
$files = @(
    "frontend\package.json",
    "frontend\next.config.js",
    "frontend\src\app\layout.tsx",
    "frontend\src\app\page.tsx",
    "frontend\src\app\login\page.tsx",
    "frontend\src\app\dashboard\page.tsx"
)

$allFilesExist = $true
foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "   ✅ $file" -ForegroundColor Green
    } else {
        Write-Host "   ❌ $file MISSING!" -ForegroundColor Red
        $allFilesExist = $false
    }
}

Write-Host ""

# Summary
Write-Host "═══════════════════════════════════════" -ForegroundColor Cyan
if ($allFilesExist) {
    Write-Host "✅ All checks passed!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Ready to start frontend!" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Run: .\START_FRONTEND.ps1" -ForegroundColor Yellow
} else {
    Write-Host "❌ Some checks failed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please fix the issues above before starting." -ForegroundColor Yellow
}
Write-Host "═══════════════════════════════════════" -ForegroundColor Cyan
