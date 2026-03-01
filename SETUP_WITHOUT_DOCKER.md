# Setup Without Docker

Since Docker is not available on your system, here's how to run the frontend standalone for development and testing.

## Prerequisites

- Node.js v18 or higher (you have v24.13.0 ✅)
- npm (you have v11.6.2 ✅)

## Quick Setup (Frontend Only)

### Step 1: Install Dependencies

The installation is currently running. Wait for it to complete (it may take 3-5 minutes).

```bash
npm install
```

### Step 2: Start Frontend Only

```bash
cd frontend
npm run dev
```

The frontend will start on http://localhost:3000

## Important Notes

### Without Backend Services

Since Docker is not available, you won't have:
- PostgreSQL database
- Redis cache
- API service
- ML service
- WebSocket service

### What You Can See

You can still view the frontend UI:
- ✅ Homepage design
- ✅ Login page layout
- ✅ Dashboard UI structure
- ✅ Equipment management page layout
- ✅ Predictions panel design
- ✅ Alerts page layout
- ✅ Tasks board design

### What Won't Work

Without the backend services:
- ❌ Login functionality (no API)
- ❌ Data loading (no database)
- ❌ Real-time updates (no WebSocket)
- ❌ API calls will fail

## Alternative: Install Docker

To run the full system, you need Docker Desktop:

### Install Docker Desktop for Windows

1. Download from: https://www.docker.com/products/docker-desktop/
2. Install Docker Desktop
3. Start Docker Desktop
4. Wait for Docker to be ready
5. Then run:

```bash
npm run docker:up
npm run migrate
npm run dev
```

## Alternative: Use Mock Data

If you want to see the frontend with data but without backend, you can modify the frontend to use mock data:

### Create Mock Data File

Create `frontend/src/lib/mock-data.ts`:

```typescript
export const mockEquipment = [
  {
    id: '1',
    name: 'Lab PC 1',
    type: 'computer',
    location: 'Computer Lab A',
    status: 'active',
    manufacturer: 'Dell',
    model: 'OptiPlex 7090'
  },
  {
    id: '2',
    name: 'Projector 1',
    type: 'projector',
    location: 'Classroom 101',
    status: 'active',
    manufacturer: 'Epson',
    model: 'EB-2250U'
  }
];

export const mockPredictions = [
  {
    id: '1',
    equipmentName: 'Lab PC 1',
    failureProbability: 0.85,
    predictedFailureMode: 'overheating',
    estimatedTimeToFailure: 7,
    confidence: 0.92,
    predictionDate: new Date().toISOString(),
    recommendedAction: 'Schedule maintenance to clean cooling system'
  }
];

export const mockAlerts = [
  {
    id: '1',
    title: 'High Temperature Alert',
    message: 'Lab PC 1 temperature exceeds safe threshold',
    severity: 'critical',
    status: 'active',
    equipmentName: 'Lab PC 1',
    createdAt: new Date().toISOString()
  }
];

export const mockTasks = [
  {
    id: '1',
    title: 'Clean cooling system',
    description: 'Clean dust from Lab PC 1 cooling fans',
    priority: 'high',
    status: 'pending',
    dueDate: new Date(Date.now() + 7 * 24 * 60 * 60 * 1000).toISOString(),
    assignedToName: 'John Doe'
  }
];
```

### Modify Pages to Use Mock Data

In each page, replace API calls with mock data during development.

## Current Status

Your `npm install` is running. Once it completes:

1. Check if it finished successfully:
   ```bash
   npm list --depth=0
   ```

2. Start the frontend:
   ```bash
   cd frontend
   npm run dev
   ```

3. Open http://localhost:3000 in your browser

## Troubleshooting

### Installation Taking Too Long?

The installation may take 5-10 minutes depending on your internet speed. Be patient.

### Installation Failed?

Try:
```bash
npm cache clean --force
npm install
```

### Port 3000 Already in Use?

```bash
# Find process using port 3000
netstat -ano | findstr :3000

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

### Node Version Warning?

You're using Node v24.13.0, which is very new. Some packages may show warnings but should still work.

## Next Steps

1. **Wait for npm install to complete**
2. **Start frontend**: `cd frontend && npm run dev`
3. **View the UI**: http://localhost:3000
4. **Install Docker** if you want full functionality
5. **Or use mock data** for development

## Full System Requirements

To run the complete system with all features:

- ✅ Node.js 18+ (you have this)
- ✅ npm 9+ (you have this)
- ❌ Docker Desktop (you need to install this)
- ❌ Docker Compose (comes with Docker Desktop)

## Questions?

- Frontend only: You can see the UI but no data
- Full system: You need Docker for database and backend services
- Mock data: You can add fake data to see how it looks

---

**Current Status**: Installing dependencies...  
**Next Step**: Wait for installation to complete, then start frontend  
**Time Estimate**: 5-10 minutes for installation
