# Install Docker on Windows - Complete Guide

To run the full Predictive Maintenance System with all features, you need Docker Desktop.

## Why You Need Docker

Docker provides:
- ✅ PostgreSQL database (stores all equipment, predictions, alerts, tasks)
- ✅ TimescaleDB (time-series sensor data)
- ✅ Redis (caching and sessions)
- ✅ MinIO (file storage)

Without Docker, the system cannot store or retrieve data.

## Step-by-Step Installation

### Step 1: Download Docker Desktop

1. Go to: https://www.docker.com/products/docker-desktop/
2. Click "Download for Windows"
3. Wait for the installer to download (about 500MB)

### Step 2: Install Docker Desktop

1. Run the installer (Docker Desktop Installer.exe)
2. Follow the installation wizard
3. **Important**: Enable WSL 2 if prompted (recommended)
4. Click "Install"
5. Wait for installation to complete (5-10 minutes)
6. Click "Close and restart" when prompted

### Step 3: Start Docker Desktop

1. Open Docker Desktop from Start Menu
2. Wait for Docker to start (you'll see "Docker Desktop is running" in system tray)
3. Accept the terms if prompted
4. Skip the tutorial (optional)

### Step 4: Verify Docker is Running

Open PowerShell and run:

```powershell
docker --version
docker-compose --version
```

You should see version numbers like:
```
Docker version 24.x.x
Docker Compose version v2.x.x
```

## After Docker is Installed

Once Docker is running, come back to your project folder and run:

### 1. Install Dependencies (if not already done)

```bash
npm install
```

### 2. Start All Services

```bash
# Start Docker containers (PostgreSQL, Redis, MinIO)
npm run docker:up
```

Wait about 30 seconds for services to start.

### 3. Setup Database

```bash
# Run database migrations
npm run migrate
```

This creates all tables and adds the default admin user.

### 4. Start Application

```bash
# Start API, ML, WebSocket, and Frontend
npm run dev
```

### 5. Access the Application

Open your browser and go to:
- **Frontend**: http://localhost:3000
- **Login**: admin@predictivemaintenance.com / admin123

## What You'll Get

### Full Functionality
- ✅ User authentication and login
- ✅ Equipment management (add, edit, delete)
- ✅ Sensor data collection
- ✅ AI-powered failure predictions
- ✅ Alert management (acknowledge, resolve)
- ✅ Maintenance task tracking
- ✅ Real-time updates via WebSocket
- ✅ All data persisted in database

### All Services Running
- ✅ Frontend (Next.js) - Port 3000
- ✅ API Service (Fastify) - Port 3000/api/v1
- ✅ ML Service (FastAPI) - Port 8000
- ✅ WebSocket Service - Port 3001
- ✅ PostgreSQL Database - Port 5432
- ✅ Redis Cache - Port 6379
- ✅ MinIO Storage - Port 9000

## Troubleshooting Docker Installation

### Issue: "WSL 2 installation is incomplete"

1. Open PowerShell as Administrator
2. Run: `wsl --install`
3. Restart your computer
4. Start Docker Desktop again

### Issue: "Docker Desktop requires Windows 10/11"

- You need Windows 10 version 2004 or higher, or Windows 11
- Update Windows if needed

### Issue: "Virtualization is not enabled"

1. Restart computer
2. Enter BIOS/UEFI (usually press F2, F10, or Del during startup)
3. Enable "Virtualization Technology" or "Intel VT-x" or "AMD-V"
4. Save and exit BIOS
5. Start Docker Desktop

### Issue: Docker Desktop won't start

1. Close Docker Desktop
2. Open Task Manager (Ctrl+Shift+Esc)
3. End all Docker processes
4. Restart Docker Desktop

## Alternative: Use Docker Toolbox (Older Systems)

If your system doesn't support Docker Desktop:

1. Download Docker Toolbox: https://github.com/docker/toolbox/releases
2. Install Docker Toolbox
3. Use Docker Quickstart Terminal instead of PowerShell

## System Requirements

### Minimum Requirements
- Windows 10 64-bit: Pro, Enterprise, or Education (Build 19041 or higher)
- OR Windows 11 64-bit
- 4GB RAM (8GB recommended)
- Virtualization enabled in BIOS
- WSL 2 feature enabled

### Check Your Windows Version

```powershell
winver
```

You should see version 2004 or higher.

## Quick Commands After Installation

```bash
# Check Docker status
docker ps

# View Docker logs
docker-compose logs -f

# Stop all containers
npm run docker:down

# Restart containers
docker-compose restart

# Remove all containers and data (fresh start)
docker-compose down -v
npm run docker:up
npm run migrate
```

## What Happens When You Run npm run docker:up

Docker will download and start:

1. **PostgreSQL + TimescaleDB** (Database)
   - Stores equipment, users, predictions, alerts, tasks
   - Time-series sensor data
   - About 200MB download

2. **Redis** (Cache)
   - Session management
   - Real-time pub/sub
   - About 30MB download

3. **MinIO** (Object Storage)
   - File uploads
   - Model storage
   - About 50MB download

Total download: ~300MB (first time only)

## Timeline

- **Docker Desktop Download**: 5-10 minutes
- **Docker Desktop Installation**: 5-10 minutes
- **First Docker Compose Up**: 5-10 minutes (downloads images)
- **Database Migration**: 10 seconds
- **Start Application**: 30 seconds

**Total Time**: 20-30 minutes for first-time setup

## After Everything is Running

You'll have a fully functional system:

```
✅ Login to dashboard
✅ Add equipment (computers, projectors, ACs, etc.)
✅ Configure sensors
✅ Ingest sensor data
✅ Generate AI predictions
✅ Receive alerts
✅ Create maintenance tasks
✅ Real-time updates across all pages
✅ All data saved to database
```

## Need Help?

### Docker Desktop Not Installing?
- Check Windows version (must be Windows 10 2004+ or Windows 11)
- Enable virtualization in BIOS
- Run Windows Update

### Docker Installed But Not Starting?
- Check if WSL 2 is installed: `wsl --status`
- Restart computer
- Check Docker Desktop logs in Settings > Troubleshoot

### Still Having Issues?
- Visit Docker documentation: https://docs.docker.com/desktop/install/windows-install/
- Check Docker forums: https://forums.docker.com/

## Summary

**To get full functionality:**

1. ✅ Install Docker Desktop (20-30 minutes)
2. ✅ Run `npm install` (if not done)
3. ✅ Run `npm run docker:up`
4. ✅ Run `npm run migrate`
5. ✅ Run `npm run dev`
6. ✅ Open http://localhost:3000
7. ✅ Login and start using the system!

**Without Docker:**
- ❌ No database
- ❌ No data storage
- ❌ No API functionality
- ❌ Only UI mockup visible

---

**Next Step**: Install Docker Desktop from https://www.docker.com/products/docker-desktop/

Once Docker is installed and running, come back and run:
```bash
npm run docker:up
npm run migrate
npm run dev
```

Then you'll have the complete system with all data and functionality! 🚀
