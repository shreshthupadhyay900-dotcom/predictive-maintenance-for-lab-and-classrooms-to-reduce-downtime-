# 🚀 Deployment Guide - Predictive Maintenance System

## Deployment Options

1. **Docker Compose (Recommended)** - Deploy everything with one command
2. **Vercel** - Deploy frontend only (free tier available)
3. **Railway** - Deploy full stack (free tier available)
4. **AWS/Azure/GCP** - Production deployment
5. **Local Network** - Deploy on local server

---

## Option 1: Docker Compose (Easiest)

### Prerequisites
- Docker Desktop installed
- Docker Compose installed

### Steps

1. **Build all services**
```bash
docker-compose build
```

2. **Start all services**
```bash
docker-compose up -d
```

3. **Run database migrations**
```bash
npm run migrate
```

4. **Access the application**
- Frontend: http://localhost:3000
- API: http://localhost:3000/api
- ML Service: http://localhost:8000
- MinIO Console: http://localhost:9001

### Production Configuration

Create `.env.production`:
```env
NODE_ENV=production
DATABASE_URL=postgresql://postgres:postgres123@postgres:5432/predictive_maintenance
REDIS_URL=redis://:redis123@redis:6379
MINIO_ENDPOINT=minio
MINIO_PORT=9000
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
API_URL=http://localhost:3000
WS_URL=http://localhost:3001
```

### Deploy to Production Server

```bash
# 1. Copy files to server
scp -r . user@your-server:/path/to/app

# 2. SSH into server
ssh user@your-server

# 3. Navigate to app directory
cd /path/to/app

# 4. Start services
docker-compose -f docker-compose.yml up -d

# 5. Run migrations
npm run migrate
```

---

## Option 2: Vercel (Frontend Only)

### Prerequisites
- Vercel account (free)
- GitHub repository

### Steps

1. **Push code to GitHub**
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/yourusername/predictive-maintenance.git
git push -u origin main
```

2. **Deploy to Vercel**
- Go to https://vercel.com
- Click "New Project"
- Import your GitHub repository
- Configure:
  - Framework: Next.js
  - Root Directory: `frontend`
  - Build Command: `npm run build`
  - Output Directory: `.next`

3. **Set Environment Variables**
```
API_URL=https://your-api-domain.com
WS_URL=wss://your-ws-domain.com
```

4. **Deploy**
- Click "Deploy"
- Wait for deployment to complete
- Your frontend will be live at: `https://your-project.vercel.app`

### Note
You'll need to deploy the backend separately (see Railway or AWS options).

---

## Option 3: Railway (Full Stack)

### Prerequisites
- Railway account (free tier available)
- GitHub repository

### Steps

1. **Push to GitHub** (if not already done)
```bash
git init
git add .
git commit -m "Initial commit"
git push -u origin main
```

2. **Deploy to Railway**
- Go to https://railway.app
- Click "New Project"
- Select "Deploy from GitHub repo"
- Choose your repository

3. **Add Services**

**PostgreSQL:**
- Click "New" → "Database" → "PostgreSQL"
- Railway will provide connection URL

**Redis:**
- Click "New" → "Database" → "Redis"
- Railway will provide connection URL

**API Service:**
- Click "New" → "GitHub Repo"
- Select your repo
- Set Root Directory: `services/api`
- Add environment variables:
  ```
  NODE_ENV=production
  DATABASE_URL=${{Postgres.DATABASE_URL}}
  REDIS_URL=${{Redis.REDIS_URL}}
  JWT_SECRET=your-secret-key
  PORT=3000
  ```

**ML Service:**
- Click "New" → "GitHub Repo"
- Select your repo
- Set Root Directory: `services/ml`
- Add environment variables:
  ```
  DATABASE_URL=${{Postgres.DATABASE_URL}}
  PORT=8000
  ```

**WebSocket Service:**
- Click "New" → "GitHub Repo"
- Select your repo
- Set Root Directory: `services/websocket`
- Add environment variables:
  ```
  REDIS_URL=${{Redis.REDIS_URL}}
  PORT=3001
  ```

**Frontend:**
- Click "New" → "GitHub Repo"
- Select your repo
- Set Root Directory: `frontend`
- Add environment variables:
  ```
  API_URL=${{API.RAILWAY_PUBLIC_DOMAIN}}
  WS_URL=${{WebSocket.RAILWAY_PUBLIC_DOMAIN}}
  ```

4. **Run Migrations**
- In API service settings, add a deployment command:
  ```
  npm run migrate && npm start
  ```

5. **Access Your App**
- Frontend URL: Provided by Railway
- API URL: Provided by Railway
- All services will be live!

---

## Option 4: AWS Deployment

### Architecture
- **Frontend:** AWS Amplify or S3 + CloudFront
- **Backend:** ECS or EC2
- **Database:** RDS PostgreSQL
- **Cache:** ElastiCache Redis
- **Storage:** S3

### Steps

1. **Create RDS PostgreSQL Database**
```bash
aws rds create-db-instance \
  --db-instance-identifier predictive-maintenance-db \
  --db-instance-class db.t3.micro \
  --engine postgres \
  --master-username postgres \
  --master-user-password YourPassword123 \
  --allocated-storage 20
```

2. **Create ElastiCache Redis**
```bash
aws elasticache create-cache-cluster \
  --cache-cluster-id predictive-maintenance-redis \
  --cache-node-type cache.t3.micro \
  --engine redis \
  --num-cache-nodes 1
```

3. **Deploy Frontend to Amplify**
```bash
# Install Amplify CLI
npm install -g @aws-amplify/cli

# Initialize Amplify
cd frontend
amplify init

# Deploy
amplify publish
```

4. **Deploy Backend to ECS**
- Create ECR repositories
- Build and push Docker images
- Create ECS cluster
- Create task definitions
- Create services

### Detailed AWS Guide
See `AWS_DEPLOYMENT.md` for complete AWS deployment instructions.

---

## Option 5: Azure Deployment

### Services
- **Frontend:** Azure Static Web Apps
- **Backend:** Azure Container Instances or App Service
- **Database:** Azure Database for PostgreSQL
- **Cache:** Azure Cache for Redis

### Steps

1. **Create Resource Group**
```bash
az group create --name predictive-maintenance --location eastus
```

2. **Create PostgreSQL Database**
```bash
az postgres server create \
  --resource-group predictive-maintenance \
  --name predictive-maintenance-db \
  --location eastus \
  --admin-user postgres \
  --admin-password YourPassword123 \
  --sku-name B_Gen5_1
```

3. **Create Redis Cache**
```bash
az redis create \
  --resource-group predictive-maintenance \
  --name predictive-maintenance-redis \
  --location eastus \
  --sku Basic \
  --vm-size c0
```

4. **Deploy Frontend**
```bash
cd frontend
az staticwebapp create \
  --name predictive-maintenance-frontend \
  --resource-group predictive-maintenance \
  --source . \
  --location eastus \
  --branch main \
  --app-location "/" \
  --output-location ".next"
```

5. **Deploy Backend**
```bash
cd services/api
az webapp up \
  --name predictive-maintenance-api \
  --resource-group predictive-maintenance \
  --runtime "NODE|18-lts"
```

---

## Option 6: Google Cloud Platform

### Services
- **Frontend:** Cloud Run or Firebase Hosting
- **Backend:** Cloud Run
- **Database:** Cloud SQL PostgreSQL
- **Cache:** Memorystore Redis

### Steps

1. **Create Cloud SQL Instance**
```bash
gcloud sql instances create predictive-maintenance-db \
  --database-version=POSTGRES_14 \
  --tier=db-f1-micro \
  --region=us-central1
```

2. **Create Redis Instance**
```bash
gcloud redis instances create predictive-maintenance-redis \
  --size=1 \
  --region=us-central1 \
  --tier=basic
```

3. **Deploy to Cloud Run**
```bash
# Build and deploy API
cd services/api
gcloud builds submit --tag gcr.io/PROJECT_ID/api
gcloud run deploy api --image gcr.io/PROJECT_ID/api --platform managed

# Build and deploy Frontend
cd frontend
gcloud builds submit --tag gcr.io/PROJECT_ID/frontend
gcloud run deploy frontend --image gcr.io/PROJECT_ID/frontend --platform managed
```

---

## Option 7: DigitalOcean

### Services
- **Droplet:** Ubuntu server
- **Managed Database:** PostgreSQL
- **Managed Redis:** Redis cluster
- **App Platform:** For frontend

### Steps

1. **Create Droplet**
- Go to DigitalOcean dashboard
- Create Droplet (Ubuntu 22.04)
- Choose size (minimum 2GB RAM)

2. **Create Managed Databases**
- Create PostgreSQL database
- Create Redis cluster

3. **Deploy to Droplet**
```bash
# SSH into droplet
ssh root@your-droplet-ip

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh

# Clone repository
git clone https://github.com/yourusername/predictive-maintenance.git
cd predictive-maintenance

# Configure environment
cp .env.example .env
nano .env  # Edit with your database URLs

# Start services
docker-compose up -d

# Run migrations
npm run migrate
```

4. **Setup Domain and SSL**
```bash
# Install Nginx
apt install nginx

# Install Certbot
apt install certbot python3-certbot-nginx

# Get SSL certificate
certbot --nginx -d yourdomain.com
```

---

## Option 8: Heroku

### Prerequisites
- Heroku account
- Heroku CLI installed

### Steps

1. **Login to Heroku**
```bash
heroku login
```

2. **Create Apps**
```bash
# Create API app
heroku create predictive-maintenance-api

# Create Frontend app
heroku create predictive-maintenance-frontend

# Create ML app
heroku create predictive-maintenance-ml

# Create WebSocket app
heroku create predictive-maintenance-ws
```

3. **Add Databases**
```bash
# Add PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev -a predictive-maintenance-api

# Add Redis
heroku addons:create heroku-redis:hobby-dev -a predictive-maintenance-api
```

4. **Deploy Services**
```bash
# Deploy API
cd services/api
git init
heroku git:remote -a predictive-maintenance-api
git add .
git commit -m "Deploy API"
git push heroku main

# Deploy Frontend
cd ../../frontend
git init
heroku git:remote -a predictive-maintenance-frontend
git add .
git commit -m "Deploy Frontend"
git push heroku main
```

---

## Environment Variables

### Frontend (.env)
```env
NEXT_PUBLIC_API_URL=https://your-api-domain.com
NEXT_PUBLIC_WS_URL=wss://your-ws-domain.com
```

### API Service (.env)
```env
NODE_ENV=production
PORT=3000
DATABASE_URL=postgresql://user:pass@host:5432/dbname
REDIS_URL=redis://user:pass@host:6379
JWT_SECRET=your-super-secret-key-min-32-chars
JWT_REFRESH_SECRET=your-refresh-secret-key-min-32-chars
MINIO_ENDPOINT=your-minio-host
MINIO_PORT=9000
MINIO_ACCESS_KEY=your-access-key
MINIO_SECRET_KEY=your-secret-key
```

### ML Service (.env)
```env
DATABASE_URL=postgresql://user:pass@host:5432/dbname
PORT=8000
```

### WebSocket Service (.env)
```env
PORT=3001
REDIS_URL=redis://user:pass@host:6379
JWT_SECRET=same-as-api-service
```

---

## Post-Deployment Checklist

- [ ] All services are running
- [ ] Database migrations completed
- [ ] Environment variables configured
- [ ] SSL certificates installed
- [ ] Domain configured
- [ ] Health checks passing
- [ ] Can login to application
- [ ] Can create equipment
- [ ] Can view predictions
- [ ] Real-time updates working
- [ ] Backups configured
- [ ] Monitoring setup

---

## Monitoring & Maintenance

### Health Checks
```bash
# Check API
curl https://your-domain.com/api/health

# Check ML Service
curl https://your-ml-domain.com/health

# Check WebSocket
curl https://your-ws-domain.com/health
```

### Logs
```bash
# Docker Compose
docker-compose logs -f

# Railway
railway logs

# Heroku
heroku logs --tail -a your-app-name

# AWS
aws logs tail /aws/ecs/your-service --follow
```

### Backups
```bash
# PostgreSQL backup
pg_dump -h your-host -U postgres predictive_maintenance > backup.sql

# Restore
psql -h your-host -U postgres predictive_maintenance < backup.sql
```

---

## Cost Estimates

### Free Tier Options
- **Vercel:** Free for frontend
- **Railway:** $5/month credit (free tier)
- **Heroku:** Free tier (limited)
- **Render:** Free tier available

### Paid Options
- **DigitalOcean:** ~$20-50/month
- **AWS:** ~$30-100/month
- **Azure:** ~$30-100/month
- **GCP:** ~$30-100/month

---

## Quick Deploy Commands

### Railway (Fastest)
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Deploy
railway up
```

### Vercel (Frontend Only)
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
cd frontend
vercel
```

### Docker Compose (Local/Server)
```bash
docker-compose up -d
npm run migrate
```

---

## Need Help?

- Check `DEPLOYMENT_TROUBLESHOOTING.md`
- Check service-specific logs
- Verify environment variables
- Check database connections
- Verify SSL certificates

---

**Recommended for Hackathon Demo:** Use Railway or Docker Compose on a local server!

**Recommended for Production:** Use AWS/Azure/GCP with proper monitoring and backups!
