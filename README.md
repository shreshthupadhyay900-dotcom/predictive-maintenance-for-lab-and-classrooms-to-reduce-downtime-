# Predictive Maintenance System

AI-powered predictive maintenance system for educational labs and classrooms that proactively detects equipment failures to reduce downtime, maintenance costs, and learning disruption.

## 🚀 Quick Start

**New here? Start with [START_HERE.md](START_HERE.md) for a 3-minute setup guide!**

```bash
npm install && npm run docker:up && npm run migrate && npm run dev
```

Then open http://localhost:3000 and login with:
- Email: `admin@predictivemaintenance.com`
- Password: `admin123`

## 📊 Project Status: 70% Complete ✅

- ✅ Backend API (40+ endpoints)
- ✅ ML Service (AI predictions)
- ✅ WebSocket (Real-time updates)
- ✅ Frontend (All management pages)
- ✅ Database (PostgreSQL + TimescaleDB)
- ✅ Documentation (Comprehensive)

**Production-ready for core functionality!**

## Features

- **Real-time Monitoring**: Track equipment health status with live sensor data
- **AI-Powered Predictions**: ML models predict failures before they occur
- **Automated Alerts**: Multi-channel notifications (email, SMS, in-app)
- **Maintenance Scheduling**: Automated task creation and technician assignment
- **Interactive Dashboards**: Modern UI with real-time updates
- **Analytics & Reporting**: Comprehensive insights and cost tracking
- **Role-Based Access**: Admin, Manager, Technician, and Viewer roles
- **Scalable Architecture**: Microservices with Kubernetes deployment

## Technology Stack

### Frontend
- Next.js 14 (React 18) with TypeScript
- Tailwind CSS + Material UI
- Recharts for data visualization
- Framer Motion for animations
- Socket.io for real-time updates

### Backend
- Node.js with Fastify (API service)
- Python with FastAPI (ML service)
- PostgreSQL + TimescaleDB (time-series data)
- Redis (caching & real-time)
- MinIO (object storage)

### ML/AI
- scikit-learn, XGBoost, TensorFlow/Keras
- Random Forest, LSTM models
- Automated retraining pipeline

### Infrastructure
- Docker & Docker Compose
- Kubernetes with Helm
- Prometheus + Grafana (monitoring)
- ELK Stack (logging)

## Quick Start

### Prerequisites

- Node.js >= 18.0.0
- Docker & Docker Compose
- npm >= 9.0.0

### Automated Setup (Recommended)

**Linux/Mac:**
```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

**Windows (PowerShell):**
```powershell
.\scripts\setup.ps1
```

### Manual Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd predictive-maintenance-system
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

4. **Start infrastructure services**
   ```bash
   npm run docker:up
   ```

5. **Run database migrations**
   ```bash
   npm run migrate
   ```

6. **Start development servers**
   ```bash
   npm run dev
   ```

The application will be available at:
- Frontend: http://localhost:3000
- API: http://localhost:3000/api
- MinIO Console: http://localhost:9001

### Default Credentials

- **Email:** admin@predictivemaintenance.com
- **Password:** admin123

⚠️ Change these credentials in production!

## Project Structure

```
predictive-maintenance-system/
├── services/
│   ├── api/              # REST API service (Node.js/Fastify)
│   ├── ml/               # ML service (Python/FastAPI)
│   ├── ingestion/        # Sensor data ingestion
│   ├── alert/            # Alert and notification service
│   ├── scheduler/        # Maintenance scheduler
│   └── websocket/        # WebSocket service
├── frontend/             # Next.js frontend application
├── database/             # Database migrations and seeds
├── docker-compose.yml    # Development environment
└── README.md
```

## Development

### Running Tests

```bash
# Run all tests
npm test

# Run unit tests
npm run test:unit

# Run property-based tests
npm run test:property

# Run with coverage
npm run test:coverage
```

### Code Quality

```bash
# Lint code
npm run lint

# Type check
npm run type-check

# Format code
npm run format
```

### Building for Production

```bash
# Build all services
npm run build

# Build specific service
npm run build --workspace=services/api
```

## Deployment

### Docker

```bash
# Build images
docker-compose build

# Start services
docker-compose up -d
```

### Kubernetes

```bash
# Deploy with Helm
helm install pms ./helm/predictive-maintenance-system

# Check status
kubectl get pods -n predictive-maintenance-prod
```

## API Documentation

API documentation is available at:
- Swagger UI: http://localhost:3000/docs
- OpenAPI Spec: http://localhost:3000/api/openapi.json

## Monitoring

- Prometheus: http://localhost:9090
- Grafana: http://localhost:3002
- Kibana: http://localhost:5601

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Support

For support, email support@predictivemaintenance.com or open an issue on GitHub.
