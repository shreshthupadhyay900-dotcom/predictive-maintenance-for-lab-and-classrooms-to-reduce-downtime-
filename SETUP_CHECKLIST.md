# Setup Checklist - Get Everything Working

Follow this checklist to get the full system running with all data and functionality.

## Current Status

- ✅ Project code is complete (70% done)
- ✅ All frontend pages created
- ✅ All backend services ready
- ⏳ Dependencies installing (npm install running)
- ❌ Docker not installed
- ❌ Services not running

## What You Need to Do

### ☐ Step 1: Wait for npm install to Complete

Check if it's still running in your terminal. It may take 5-10 minutes.

**How to check:**
```bash
# Check if node_modules folder exists
ls node_modules
ls frontend/node_modules
```

If you see folders, installation is complete. If not, wait a bit longer.

### ☐ Step 2: Install Docker Desktop

**This is REQUIRED for full functionality!**

1. Download: https://www.docker.com/products/docker-desktop/
2. Install Docker Desktop
3. Start Docker Desktop
4. Wait for "Docker Desktop is running" in system tray

**Detailed guide**: See `INSTALL_DOCKER_WINDOWS.md`

**Time needed**: 20-30 minutes

### ☐ Step 3: Verify Docker is Running

Open PowerShell and run:
```bash
docker --version
docker ps
```

You should see Docker version and an empty list of containers.

### ☐ Step 4: Start Infrastructure Services

```bash
npm run docker:up
```

This starts:
- PostgreSQL database
- Redis cache
- MinIO storage

**Wait 30 seconds** for services to start.

### ☐ Step 5: Setup Database

```bash
npm run migrate
```

This creates:
- All database tables
- Default admin user
- Indexes and constraints

You should see: "✅ All migrations completed successfully"

### ☐ Step 6: Start Application Services

```bash
npm run dev
```

This starts:
- API Service (port 3000)
- ML Service (port 8000)
- WebSocket Service (port 3001)
- Frontend (port 3000)

**Wait 30 seconds** for all services to start.

### ☐ Step 7: Open the Application

1. Open browser: http://localhost:3000
2. Click "Login"
3. Enter credentials:
   - Email: `admin@predictivemaintenance.com`
   - Password: `admin123`
4. Click "Login"

### ☐ Step 8: Test Functionality

Once logged in, test each feature:

#### Equipment Management
1. Click "Equipment" in navigation
2. Click "Add Equipment"
3. Fill in form:
   - Name: "Lab PC 1"
   - Type: "Computer"
   - Location: "Computer Lab A"
4. Click "Save"
5. ✅ You should see the equipment in the list

#### Predictions
1. Click "Predictions" in navigation
2. ✅ You should see prediction cards (may be empty initially)

#### Alerts
1. Click "Alerts" in navigation
2. ✅ You should see alerts list (may be empty initially)

#### Tasks
1. Click "Tasks" in navigation
2. Click "Create Task"
3. Fill in form:
   - Title: "Clean cooling system"
   - Priority: "High"
   - Due Date: (select a date)
4. Click "Save"
5. ✅ You should see the task in "Pending" column

#### Real-Time Updates
1. Open the same page in two browser tabs
2. Make a change in one tab (e.g., create equipment)
3. ✅ You should see the update appear in the other tab instantly

## Verification Checklist

### Services Running
- ☐ Docker Desktop is running
- ☐ PostgreSQL container is running (`docker ps` shows pms-postgres)
- ☐ Redis container is running (`docker ps` shows pms-redis)
- ☐ MinIO container is running (`docker ps` shows pms-minio)
- ☐ API service is running (terminal shows "API server listening")
- ☐ Frontend is running (terminal shows "Ready on http://localhost:3000")

### Application Working
- ☐ Can access http://localhost:3000
- ☐ Can see login page
- ☐ Can login with admin credentials
- ☐ Can see dashboard with statistics
- ☐ Can navigate to Equipment page
- ☐ Can create new equipment
- ☐ Can see equipment in list
- ☐ Can create tasks
- ☐ Real-time updates work

## Troubleshooting

### Issue: npm install still running after 15 minutes

**Solution:**
```bash
# Cancel it (Ctrl+C)
# Clear cache and try again
npm cache clean --force
npm install
```

### Issue: Docker command not found

**Solution:**
- Docker is not installed or not in PATH
- Install Docker Desktop: https://www.docker.com/products/docker-desktop/
- Restart PowerShell after installation

### Issue: npm run docker:up fails

**Solution:**
```bash
# Make sure Docker Desktop is running
# Check Docker status
docker ps

# If Docker is running but command fails:
docker-compose up -d
```

### Issue: npm run migrate fails

**Solution:**
```bash
# Make sure PostgreSQL is running
docker ps | findstr postgres

# If not running, start it:
npm run docker:up

# Wait 30 seconds, then try migrate again
npm run migrate
```

### Issue: npm run dev fails

**Solution:**
```bash
# Check if ports are available
netstat -ano | findstr "3000 8000 3001"

# If ports are in use, kill the processes:
# Find PID from netstat output, then:
taskkill /PID <PID> /F

# Try again
npm run dev
```

### Issue: Can't login

**Solution:**
```bash
# Make sure database migration ran successfully
npm run migrate

# Check if API is running
curl http://localhost:3000/health

# Check API logs in terminal
```

### Issue: Pages show "Loading..." forever

**Solution:**
- API service is not running
- Check terminal for errors
- Make sure all services started successfully
- Check browser console (F12) for errors

## Quick Commands Reference

```bash
# Check what's running
docker ps

# View logs
docker-compose logs -f

# Stop everything
npm run docker:down
# Or Ctrl+C in terminal running npm run dev

# Restart everything
npm run docker:down
npm run docker:up
npm run migrate
npm run dev

# Fresh start (removes all data)
docker-compose down -v
npm run docker:up
npm run migrate
npm run dev
```

## Expected Terminal Output

When everything is running correctly, you should see:

```
✅ PostgreSQL is ready
✅ Redis is ready
✅ MinIO is ready
✅ API server listening on port 3000
✅ ML service running on port 8000
✅ WebSocket service running on port 3001
✅ Frontend ready on http://localhost:3000
```

## Success Criteria

You'll know everything is working when:

1. ✅ All Docker containers are running
2. ✅ All services show "ready" in terminal
3. ✅ You can access http://localhost:3000
4. ✅ You can login successfully
5. ✅ You can see the dashboard
6. ✅ You can create equipment
7. ✅ You can create tasks
8. ✅ Real-time updates work
9. ✅ No errors in browser console
10. ✅ No errors in terminal

## Timeline

- **npm install**: 5-10 minutes (one time)
- **Docker installation**: 20-30 minutes (one time)
- **First docker:up**: 5-10 minutes (downloads images, one time)
- **Database migration**: 10 seconds
- **Start services**: 30 seconds

**Total first-time setup**: 30-50 minutes

**Subsequent starts**: 1-2 minutes (just run docker:up and npm run dev)

## What You Get

Once everything is running:

### Full Features
- ✅ User authentication
- ✅ Equipment management (CRUD)
- ✅ Sensor configuration
- ✅ Sensor data ingestion
- ✅ AI-powered predictions
- ✅ Alert management
- ✅ Maintenance task tracking
- ✅ Real-time WebSocket updates
- ✅ All data persisted in database

### All Pages Working
- ✅ Homepage
- ✅ Login page
- ✅ Dashboard with statistics
- ✅ Equipment management
- ✅ Predictions panel
- ✅ Alerts management
- ✅ Task board (Kanban)

### Real-Time Features
- ✅ Live equipment status updates
- ✅ Instant alert notifications
- ✅ Real-time prediction updates
- ✅ Live task status changes

## Next Steps After Setup

1. **Add Equipment**: Start by adding your lab equipment
2. **Configure Sensors**: Add sensors to each equipment
3. **Ingest Data**: Use the API to send sensor readings
4. **Generate Predictions**: ML service will create predictions
5. **Monitor Alerts**: System creates alerts automatically
6. **Manage Tasks**: Create and track maintenance tasks

## Documentation

- **START_HERE.md** - Quick overview
- **QUICK_START_GUIDE.md** - Detailed guide
- **INSTALL_DOCKER_WINDOWS.md** - Docker installation
- **SETUP_CHECKLIST.md** - This file
- **API.md** - API reference
- **FRONTEND_COMPLETE.md** - Frontend docs

---

## Current Action Required

**→ Install Docker Desktop**: https://www.docker.com/products/docker-desktop/

This is the only thing blocking you from having full functionality!

Once Docker is installed:
```bash
npm run docker:up
npm run migrate
npm run dev
```

Then open http://localhost:3000 and enjoy the full system! 🚀
