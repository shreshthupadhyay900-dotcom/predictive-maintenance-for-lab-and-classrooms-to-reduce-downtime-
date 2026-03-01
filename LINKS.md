# 🔗 Project Links & URLs

## 🌐 Application URLs

### Frontend (Next.js)
```
http://localhost:3000
```
**Default Login:**
- Email: `admin@predictivemaintenance.com`
- Password: `admin123`

**Pages:**
- Homepage: http://localhost:3000
- Login: http://localhost:3000/login
- Dashboard: http://localhost:3000/dashboard
- Equipment: http://localhost:3000/dashboard/equipment
- Predictions: http://localhost:3000/dashboard/predictions
- Alerts: http://localhost:3000/dashboard/alerts
- Tasks: http://localhost:3000/dashboard/tasks
- Analytics: http://localhost:3000/dashboard/analytics
- Reports: http://localhost:3000/dashboard/reports
- Activity: http://localhost:3000/dashboard/activity

### Backend API (Fastify)
```
http://localhost:3000/api
```

**Health Check:**
- API Health: http://localhost:3000/api/health

**API Documentation:**
- See `API.md` for all 70+ endpoints

**Example Endpoints:**
- Login: `POST http://localhost:3000/api/auth/login`
- Equipment List: `GET http://localhost:3000/api/equipment`
- Predictions: `GET http://localhost:3000/api/predictions`
- Alerts: `GET http://localhost:3000/api/alerts`
- Analytics: `GET http://localhost:3000/api/analytics/dashboard`

### ML Service (FastAPI)
```
http://localhost:8000
```

**Endpoints:**
- Health Check: http://localhost:8000/health
- Predict: `POST http://localhost:8000/predict`
- API Docs: http://localhost:8000/docs (Swagger UI)
- ReDoc: http://localhost:8000/redoc

### WebSocket Service
```
ws://localhost:3001
```

**Health Check:**
- WebSocket Health: http://localhost:3001/health

**Channels:**
- `equipment:status`
- `sensor:reading`
- `prediction:new`
- `alert:created`
- `alert:acknowledged`
- `task:updated`

## 🗄️ Database & Infrastructure

### PostgreSQL + TimescaleDB
```
Host: localhost
Port: 5432
Database: predictive_maintenance
User: postgres
Password: postgres123
```

**Connection String:**
```
postgresql://postgres:postgres123@localhost:5432/predictive_maintenance
```

**Admin Tool (pgAdmin):**
```
http://localhost:5050
Email: admin@admin.com
Password: admin
```

### Redis
```
Host: localhost
Port: 6379
Password: redis123
```

**Connection String:**
```
redis://:redis123@localhost:6379
```

**Redis Commander (Optional):**
```
http://localhost:8081
```

### MinIO (Object Storage)
```
Console: http://localhost:9001
API: http://localhost:9000
```

**Credentials:**
- Access Key: `minioadmin`
- Secret Key: `minioadmin`

## 📁 Demo Files (No Installation Required)

### Frontend Demo
```
file:///[YOUR_PROJECT_PATH]/demo.html
```
**To Open:**
- Windows: Double-click `demo.html` or right-click → Open with → Browser
- Mac: Double-click `demo.html`
- Linux: `xdg-open demo.html`

**Features:**
- Complete UI preview
- Mock data
- All pages visible
- No backend required

### Backend Test
```
file:///[YOUR_PROJECT_PATH]/backend-test.html
```
**To Open:**
- Windows: Double-click `backend-test.html`
- Mac: Double-click `backend-test.html`
- Linux: `xdg-open backend-test.html`

**Features:**
- Tests all backend services
- Auto-checks every 5 seconds
- Shows service status
- Connection diagnostics

## 🚀 Quick Start Commands

### Start Everything
```bash
# Terminal 1: Start infrastructure
npm run docker:up

# Terminal 2: Setup database
npm run migrate

# Terminal 3: Start API service
cd services/api
npm run dev

# Terminal 4: Start ML service
cd services/ml
python main.py

# Terminal 5: Start WebSocket service
cd services/websocket
npm run dev

# Terminal 6: Start frontend
cd frontend
npm run dev
```

### Or Use Docker Compose (Recommended)
```bash
# Start all services
docker-compose up -d

# Setup database
npm run migrate

# View logs
docker-compose logs -f

# Stop all services
docker-compose down
```

## 🔧 Development URLs

### Hot Reload
- Frontend: http://localhost:3000 (auto-reload on save)
- API: http://localhost:3000/api (auto-reload on save)
- ML: http://localhost:8000 (manual restart needed)

### Build Commands
```bash
# Frontend build
cd frontend
npm run build
npm run start  # Production server on port 3000

# API build
cd services/api
npm run build
npm run start  # Production server

# WebSocket build
cd services/websocket
npm run build
npm run start  # Production server
```

## 📊 Monitoring & Logs

### Docker Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f postgres
docker-compose logs -f redis
docker-compose logs -f minio
```

### Application Logs
```bash
# API logs
cd services/api
npm run dev  # Logs to console

# ML logs
cd services/ml
python main.py  # Logs to console

# WebSocket logs
cd services/websocket
npm run dev  # Logs to console
```

## 🧪 Testing URLs

### API Testing (Postman/Insomnia)
Import this base URL:
```
http://localhost:3000/api
```

**Example Requests:**

**Login:**
```bash
POST http://localhost:3000/api/auth/login
Content-Type: application/json

{
  "email": "admin@predictivemaintenance.com",
  "password": "admin123"
}
```

**Get Equipment:**
```bash
GET http://localhost:3000/api/equipment
Authorization: Bearer YOUR_JWT_TOKEN
```

**Create Prediction:**
```bash
POST http://localhost:8000/predict
Content-Type: application/json

{
  "equipment_id": "uuid-here",
  "sensor_data": {
    "temperature": 75.5,
    "vibration": 2.3,
    "runtime_hours": 1000,
    "error_count": 5
  }
}
```

### WebSocket Testing
Use a WebSocket client or browser console:

```javascript
const socket = io('http://localhost:3001', {
  auth: {
    token: 'YOUR_JWT_TOKEN'
  }
});

socket.on('connect', () => {
  console.log('Connected!');
  socket.emit('subscribe', { channel: 'equipment:status' });
});

socket.on('equipment:status', (data) => {
  console.log('Equipment update:', data);
});
```

## 📚 Documentation Links

### Local Documentation
- README: `./README.md`
- Setup Guide: `./SETUP.md`
- API Documentation: `./API.md`
- Status: `./STATUS.md`
- Quick Start: `./QUICK_START_GUIDE.md`
- Hackathon Features: `./HACKATHON_FEATURES.md`
- Final Summary: `./FINAL_SUMMARY.md`
- Latest Updates: `./LATEST_UPDATES.md`
- What's New: `./WHATS_NEW.md`

### Online Resources
- Docker Desktop: https://www.docker.com/products/docker-desktop/
- Node.js: https://nodejs.org/
- Python: https://www.python.org/
- PostgreSQL: https://www.postgresql.org/
- TimescaleDB: https://www.timescale.com/
- Redis: https://redis.io/
- MinIO: https://min.io/

## 🎯 Important Endpoints Summary

### Authentication
- `POST /api/auth/login` - Login
- `POST /api/auth/logout` - Logout
- `POST /api/auth/refresh` - Refresh token

### Equipment
- `GET /api/equipment` - List equipment
- `POST /api/equipment` - Create equipment
- `GET /api/equipment/:id` - Get equipment
- `PUT /api/equipment/:id` - Update equipment
- `DELETE /api/equipment/:id` - Delete equipment

### Predictions
- `GET /api/predictions` - List predictions
- `GET /api/predictions/:id` - Get prediction
- `POST /api/predictions` - Create prediction

### Alerts
- `GET /api/alerts` - List alerts
- `GET /api/alerts/:id` - Get alert
- `POST /api/alerts/:id/acknowledge` - Acknowledge alert
- `POST /api/alerts/:id/resolve` - Resolve alert

### Analytics
- `GET /api/analytics/dashboard` - Dashboard stats
- `GET /api/analytics/equipment-health` - Equipment health
- `GET /api/analytics/alert-trends` - Alert trends
- `GET /api/analytics/roi` - ROI calculation

### Reports
- `POST /api/reports/generate` - Generate report
- `GET /api/reports` - List reports
- `GET /api/reports/:id` - Get report
- `GET /api/reports/:id/export` - Export report

## 🔐 Default Credentials

### Application Users
**Admin:**
- Email: `admin@predictivemaintenance.com`
- Password: `admin123`
- Role: `admin`

**Manager:**
- Email: `manager@predictivemaintenance.com`
- Password: `manager123`
- Role: `manager`

**Technician:**
- Email: `tech@predictivemaintenance.com`
- Password: `tech123`
- Role: `technician`

### Infrastructure
**PostgreSQL:**
- User: `postgres`
- Password: `postgres123`

**Redis:**
- Password: `redis123`

**MinIO:**
- Access Key: `minioadmin`
- Secret Key: `minioadmin`

**pgAdmin:**
- Email: `admin@admin.com`
- Password: `admin`

## 🌍 Production URLs (When Deployed)

### Example Production Setup
```
Frontend: https://your-domain.com
API: https://api.your-domain.com
ML Service: https://ml.your-domain.com
WebSocket: wss://ws.your-domain.com
```

### Environment Variables
Update `.env` file for production:
```env
NODE_ENV=production
FRONTEND_URL=https://your-domain.com
API_URL=https://api.your-domain.com
ML_URL=https://ml.your-domain.com
WS_URL=wss://ws.your-domain.com
```

## 📱 Mobile Access (Same Network)

If you want to test on mobile devices on the same network:

1. Find your computer's IP address:
   ```bash
   # Windows
   ipconfig
   
   # Mac/Linux
   ifconfig
   ```

2. Use your IP instead of localhost:
   ```
   http://192.168.1.XXX:3000
   ```

## 🎬 Demo Presentation URLs

### For Judges/Audience
1. **Live Demo:** http://localhost:3000
2. **Offline Demo:** Open `demo.html` in browser
3. **Backend Status:** Open `backend-test.html` in browser

### Screen Share Tips
- Use full screen mode (F11)
- Zoom browser to 125% for better visibility
- Have demo.html ready as backup
- Keep backend-test.html open to show services

## 🆘 Troubleshooting URLs

### Check Service Status
- Frontend: http://localhost:3000
- API: http://localhost:3000/api/health
- ML: http://localhost:8000/health
- WebSocket: http://localhost:3001/health
- PostgreSQL: `psql -h localhost -U postgres -d predictive_maintenance`
- Redis: `redis-cli -h localhost -p 6379 -a redis123 ping`
- MinIO: http://localhost:9001

### Common Issues
**Port Already in Use:**
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:3000 | xargs kill -9
```

**Docker Not Running:**
- Start Docker Desktop
- Check: `docker ps`

**Database Connection Failed:**
- Check: `docker-compose ps`
- Restart: `docker-compose restart postgres`

## 📞 Support & Resources

### Project Repository
```
[Your GitHub/GitLab URL]
```

### Documentation
- All docs in project root
- See `README.md` for overview
- See `SETUP.md` for setup
- See `API.md` for API reference

### Quick Help
- Open `QUICK_START_GUIDE.md`
- Open `SETUP_CHECKLIST.md`
- Open `ACTION_REQUIRED.md`

## 🎉 Ready to Go!

**Main URL:** http://localhost:3000  
**Login:** admin@predictivemaintenance.com / admin123  
**Demo File:** demo.html (double-click to open)  
**Backend Test:** backend-test.html (double-click to open)  

**Start Command:**
```bash
npm run docker:up && npm run migrate && npm run dev
```

**Or just open demo.html for instant preview!**

---

**Project Status:** 85% Complete - Hackathon Ready!  
**Total Features:** 10 major features  
**Total APIs:** 70+ endpoints  

**Go win that hackathon!** 🎯🚀
