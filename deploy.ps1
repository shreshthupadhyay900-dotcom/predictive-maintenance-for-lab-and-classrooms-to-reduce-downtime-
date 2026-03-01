# Quick Deployment Script
param(
    [Parameter(Mandatory=$false)]
    [ValidateSet('docker', 'railway', 'vercel', 'render')]
    [string]$Platform = 'docker'
)

Write-Host "🚀 Deploying Predictive Maintenance System" -ForegroundColor Cyan
Write-Host "Platform: $Platform" -ForegroundColor Yellow
Write-Host ""

switch ($Platform) {
    'docker' {
        Write-Host "📦 Deploying with Docker Compose..." -ForegroundColor Green
        Write-Host ""
        
        # Check if Docker is running
        $dockerRunning = docker info 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "❌ Docker is not running!" -ForegroundColor Red
            Write-Host "Please start Docker Desktop and try again." -ForegroundColor Yellow
            exit 1
        }
        
        Write-Host "✅ Docker is running" -ForegroundColor Green
        Write-Host ""
        
        # Build images
        Write-Host "🔨 Building Docker images..." -ForegroundColor Yellow
        docker-compose build
        
        if ($LASTEXITCODE -ne 0) {
            Write-Host "❌ Build failed!" -ForegroundColor Red
            exit 1
        }
        
        Write-Host "✅ Build complete" -ForegroundColor Green
        Write-Host ""
        
        # Start services
        Write-Host "🚀 Starting services..." -ForegroundColor Yellow
        docker-compose up -d
        
        if ($LASTEXITCODE -ne 0) {
            Write-Host "❌ Failed to start services!" -ForegroundColor Red
            exit 1
        }
        
        Write-Host "✅ Services started" -ForegroundColor Green
        Write-Host ""
        
        # Wait for database
        Write-Host "⏳ Waiting for database..." -ForegroundColor Yellow
        Start-Sleep -Seconds 10
        
        # Run migrations
        Write-Host "🗄️  Running database migrations..." -ForegroundColor Yellow
        npm run migrate
        
        if ($LASTEXITCODE -ne 0) {
            Write-Host "⚠️  Migration failed, but services are running" -ForegroundColor Yellow
        } else {
            Write-Host "✅ Migrations complete" -ForegroundColor Green
        }
        
        Write-Host ""
        Write-Host "🎉 Deployment Complete!" -ForegroundColor Green
        Write-Host ""
        Write-Host "📍 Access your application:" -ForegroundColor Cyan
        Write-Host "   Frontend:  http://localhost:3000" -ForegroundColor White
        Write-Host "   API:       http://localhost:3000/api" -ForegroundColor White
        Write-Host "   ML:        http://localhost:8000" -ForegroundColor White
        Write-Host "   WebSocket: http://localhost:3001" -ForegroundColor White
        Write-Host "   MinIO:     http://localhost:9001" -ForegroundColor White
        Write-Host ""
        Write-Host "🔐 Default Login:" -ForegroundColor Cyan
        Write-Host "   Email:    admin@predictivemaintenance.com" -ForegroundColor White
        Write-Host "   Password: admin123" -ForegroundColor White
        Write-Host ""
        Write-Host "📊 View logs: docker-compose logs -f" -ForegroundColor Gray
        Write-Host "🛑 Stop services: docker-compose down" -ForegroundColor Gray
    }
    
    'railway' {
        Write-Host "🚂 Deploying to Railway..." -ForegroundColor Green
        Write-Host ""
        
        # Check if Railway CLI is installed
        $railwayInstalled = Get-Command railway -ErrorAction SilentlyContinue
        if (-not $railwayInstalled) {
            Write-Host "❌ Railway CLI not found!" -ForegroundColor Red
            Write-Host "Install it with: npm install -g @railway/cli" -ForegroundColor Yellow
            exit 1
        }
        
        Write-Host "✅ Railway CLI found" -ForegroundColor Green
        Write-Host ""
        
        # Login check
        Write-Host "🔐 Checking Railway login..." -ForegroundColor Yellow
        railway whoami
        
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Please login to Railway:" -ForegroundColor Yellow
            railway login
        }
        
        Write-Host ""
        Write-Host "🚀 Deploying to Railway..." -ForegroundColor Yellow
        railway up
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host ""
            Write-Host "🎉 Deployment Complete!" -ForegroundColor Green
            Write-Host ""
            Write-Host "View your app: railway open" -ForegroundColor Cyan
        } else {
            Write-Host "❌ Deployment failed!" -ForegroundColor Red
            exit 1
        }
    }
    
    'vercel' {
        Write-Host "▲ Deploying to Vercel..." -ForegroundColor Green
        Write-Host ""
        
        # Check if Vercel CLI is installed
        $vercelInstalled = Get-Command vercel -ErrorAction SilentlyContinue
        if (-not $vercelInstalled) {
            Write-Host "❌ Vercel CLI not found!" -ForegroundColor Red
            Write-Host "Install it with: npm install -g vercel" -ForegroundColor Yellow
            exit 1
        }
        
        Write-Host "✅ Vercel CLI found" -ForegroundColor Green
        Write-Host ""
        
        Write-Host "⚠️  Note: Vercel deploys frontend only!" -ForegroundColor Yellow
        Write-Host "You'll need to deploy backend separately." -ForegroundColor Yellow
        Write-Host ""
        
        # Deploy frontend
        Write-Host "🚀 Deploying frontend..." -ForegroundColor Yellow
        Set-Location frontend
        vercel --prod
        Set-Location ..
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host ""
            Write-Host "🎉 Frontend Deployment Complete!" -ForegroundColor Green
            Write-Host ""
            Write-Host "⚠️  Remember to:" -ForegroundColor Yellow
            Write-Host "   1. Deploy backend services separately" -ForegroundColor White
            Write-Host "   2. Update API_URL in Vercel environment variables" -ForegroundColor White
        } else {
            Write-Host "❌ Deployment failed!" -ForegroundColor Red
            exit 1
        }
    }
    
    'render' {
        Write-Host "🎨 Deploying to Render..." -ForegroundColor Green
        Write-Host ""
        
        Write-Host "📝 To deploy to Render:" -ForegroundColor Cyan
        Write-Host "   1. Push your code to GitHub" -ForegroundColor White
        Write-Host "   2. Go to https://render.com" -ForegroundColor White
        Write-Host "   3. Click 'New' → 'Blueprint'" -ForegroundColor White
        Write-Host "   4. Connect your GitHub repository" -ForegroundColor White
        Write-Host "   5. Render will use render.yaml to deploy all services" -ForegroundColor White
        Write-Host ""
        Write-Host "📄 render.yaml is already configured!" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "✨ Done!" -ForegroundColor Green
