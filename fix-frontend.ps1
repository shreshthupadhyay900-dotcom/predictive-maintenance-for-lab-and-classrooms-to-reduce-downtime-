# Fix Frontend White Screen Issue
Write-Host "🔧 Fixing Frontend White Screen Issue..." -ForegroundColor Cyan
Write-Host ""

# Step 1: Kill all node processes on port 3000
Write-Host "Step 1: Stopping conflicting processes on port 3000..." -ForegroundColor Yellow
$processes = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue | Select-Object -ExpandProperty OwningProcess -Unique
if ($processes) {
    foreach ($pid in $processes) {
        Write-Host "  Killing process $pid..." -ForegroundColor Gray
        Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue
    }
    Write-Host "  ✅ Processes stopped" -ForegroundColor Green
} else {
    Write-Host "  ℹ️  No processes found on port 3000" -ForegroundColor Gray
}
Write-Host ""

# Step 2: Clean Next.js cache
Write-Host "Step 2: Cleaning Next.js cache..." -ForegroundColor Yellow
if (Test-Path "frontend\.next") {
    Remove-Item -Path "frontend\.next" -Recurse -Force
    Write-Host "  ✅ .next folder deleted" -ForegroundColor Green
} else {
    Write-Host "  ℹ️  .next folder not found" -ForegroundColor Gray
}

if (Test-Path "frontend\node_modules\.cache") {
    Remove-Item -Path "frontend\node_modules\.cache" -Recurse -Force
    Write-Host "  ✅ Cache folder deleted" -ForegroundColor Green
}
Write-Host ""

# Step 3: Check if node_modules exists
Write-Host "Step 3: Checking dependencies..." -ForegroundColor Yellow
if (-not (Test-Path "frontend\node_modules")) {
    Write-Host "  ⚠️  node_modules not found. Installing dependencies..." -ForegroundColor Red
    Set-Location frontend
    npm install
    Set-Location ..
    Write-Host "  ✅ Dependencies installed" -ForegroundColor Green
} else {
    Write-Host "  ✅ Dependencies found" -ForegroundColor Green
}
Write-Host ""

# Step 4: Start frontend
Write-Host "Step 4: Starting frontend server..." -ForegroundColor Yellow
Write-Host "  📝 Starting on http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "⏳ Please wait for the server to start..." -ForegroundColor Yellow
Write-Host "   You should see 'Ready' message when it's ready." -ForegroundColor Gray
Write-Host ""
Write-Host "🌐 Then open: http://localhost:3000" -ForegroundColor Green
Write-Host "   Or open: frontend-test.html to test the connection" -ForegroundColor Green
Write-Host ""

Set-Location frontend
npm run dev
