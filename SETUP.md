# Predictive Maintenance System - Setup Guide

## Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** >= 18.0.0 ([Download](https://nodejs.org/))
- **npm** >= 9.0.0 (comes with Node.js)
- **Docker** and **Docker Compose** ([Download](https://www.docker.com/products/docker-desktop))
- **Git** ([Download](https://git-scm.com/))

## Step-by-Step Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd predictive-maintenance-system
```

### 2. Install Dependencies

Install all dependencies for the monorepo and workspaces:

```bash
npm install
```

This will install dependencies for:
- Root project
- API service
- Frontend application
- All other services

### 3. Set Up Environment Variables

Copy the example environment file and configure it:

```bash
cp .env.example .env
```

Edit `.env` with your configuration. For local development, the defaults should work fine.

### 4. Start Infrastructure Services

Start PostgreSQL, Redis, and MinIO using Docker Compose:

```bash
npm run docker:up
```

This will start:
- **PostgreSQL** with TimescaleDB on port 5432
- **Redis** on port 6379
- **MinIO** on ports 9000 (API) and 9001 (Console)

Verify services are running:

```bash
docker-compose ps
```

All services should show status as "Up".

### 5. Run Database Migrations

Create the database schema and seed initial data:

```bash
npm run migrate
```

This will:
- Create all necessary tables
- Set up TimescaleDB hypertables
- Create indexes
- Insert default admin user

**Default Admin Credentials:**
- Email: `admin@predictivemaintenance.com`
- Password: `admin123`

⚠️ **Important:** Change the admin password after first login in production!

### 6. Start Development Servers

Start both the API and frontend in development mode:

```bash
npm run dev
```

This will start:
- **API Server**: http://localhost:3000
- **Frontend**: http://localhost:3000 (Next.js dev server)

### 7. Verify Installation

Open your browser and navigate to:

- **Frontend**: http://localhost:3000
- **API Health Check**: http://localhost:3000/health
- **MinIO Console**: http://localhost:9001 (login: minioadmin/minioadmin)

You should see the Predictive Maintenance System homepage.

## Testing the API

### Login

```bash
curl -X POST http://localhost:3000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@predictivemaintenance.com",
    "password": "admin123"
  }'
```

Save the returned `token` for authenticated requests.

### Create Equipment

```bash
curl -X POST http://localhost:3000/api/v1/equipment \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "name": "Lab Computer 1",
    "type": "computer",
    "location": "Lab A",
    "manufacturer": "Dell",
    "model": "OptiPlex 7090",
    "serialNumber": "SN123456",
    "safetyRiskLevel": "low"
  }'
```

### List Equipment

```bash
curl http://localhost:3000/api/v1/equipment \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

## Development Workflow

### Running Individual Services

```bash
# API service only
npm run dev:api

# Frontend only
npm run dev:frontend
```

### Running Tests

```bash
# Run all tests
npm test

# Run unit tests only
npm run test:unit

# Run property-based tests
npm run test:property
```

### Code Quality

```bash
# Lint code
npm run lint

# Type check
npm run type-check
```

### Database Management

```bash
# Run migrations
npm run migrate

# View database logs
npm run docker:logs
```

### Docker Management

```bash
# Start services
npm run docker:up

# Stop services
npm run docker:down

# View logs
npm run docker:logs

# Restart services
npm run docker:down && npm run docker:up
```

## Project Structure

```
predictive-maintenance-system/
├── services/
│   ├── api/                    # REST API service
│   │   ├── src/
│   │   │   ├── auth/          # Authentication logic
│   │   │   ├── config/        # Configuration
│   │   │   ├── database/      # Database connections
│   │   │   ├── middleware/    # Express middleware
│   │   │   ├── routes/        # API routes
│   │   │   ├── types/         # TypeScript types
│   │   │   ├── utils/         # Utilities
│   │   │   └── index.ts       # Entry point
│   │   ├── Dockerfile
│   │   ├── package.json
│   │   └── tsconfig.json
│   ├── ml/                     # ML service (Python/FastAPI)
│   ├── ingestion/              # Sensor data ingestion
│   ├── alert/                  # Alert service
│   ├── scheduler/              # Maintenance scheduler
│   └── websocket/              # WebSocket service
├── frontend/                   # Next.js frontend
│   ├── src/
│   │   ├── app/               # Next.js app router
│   │   ├── components/        # React components
│   │   └── lib/               # Utilities
│   ├── package.json
│   └── tsconfig.json
├── database/
│   ├── migrations/            # SQL migration files
│   ├── init.sql              # Database initialization
│   └── migrate.js            # Migration runner
├── docker-compose.yml         # Development environment
├── package.json              # Root package.json
├── tsconfig.base.json        # Shared TypeScript config
├── .env.example              # Environment variables template
└── README.md                 # Project documentation
```

## Common Issues and Solutions

### Port Already in Use

If you get "port already in use" errors:

```bash
# Check what's using the port
lsof -i :3000  # or :5432, :6379, etc.

# Kill the process or change the port in .env
```

### Database Connection Failed

```bash
# Check if PostgreSQL is running
docker-compose ps

# View PostgreSQL logs
docker-compose logs postgres

# Restart PostgreSQL
docker-compose restart postgres
```

### Redis Connection Failed

```bash
# Check if Redis is running
docker-compose ps

# View Redis logs
docker-compose logs redis

# Restart Redis
docker-compose restart redis
```

### Migration Errors

```bash
# Drop and recreate database (WARNING: deletes all data)
docker-compose down -v
docker-compose up -d
npm run migrate
```

## Next Steps

Now that your development environment is set up:

1. **Explore the API**: Check out the available endpoints in `services/api/src/routes/`
2. **Add Features**: Start implementing additional features from the spec
3. **Write Tests**: Add unit and property-based tests
4. **Customize Frontend**: Build out the dashboard UI

## Getting Help

- Check the [README.md](README.md) for project overview
- Review the [API Documentation](http://localhost:3000/docs) (when implemented)
- Open an issue on GitHub for bugs or questions

## Production Deployment

For production deployment instructions, see [DEPLOYMENT.md](DEPLOYMENT.md) (to be created).

Key considerations:
- Change all default passwords
- Use strong JWT secrets
- Enable HTTPS/TLS
- Set up proper monitoring
- Configure backups
- Use managed database services
- Set up CI/CD pipelines
