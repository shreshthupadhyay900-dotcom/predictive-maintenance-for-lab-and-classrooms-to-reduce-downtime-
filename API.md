# API Documentation

## Base URL
```
http://localhost:3000/api/v1
```

## Authentication

All endpoints (except `/auth/login`) require a Bearer token in the Authorization header:

```
Authorization: Bearer <your-jwt-token>
```

## Endpoints

### Authentication

#### POST /auth/login
Login with email and password.

**Request:**
```json
{
  "email": "admin@predictivemaintenance.com",
  "password": "admin123"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "id": "uuid",
      "email": "admin@predictivemaintenance.com",
      "firstName": "System",
      "lastName": "Administrator",
      "role": "admin"
    }
  }
}
```

#### POST /auth/logout
Logout and invalidate session.

#### POST /auth/refresh
Refresh access token using refresh token.

### Equipment

#### GET /equipment
List all equipment with filtering and pagination.

**Query Parameters:**
- `page` (default: 1)
- `limit` (default: 20)
- `type` (optional)
- `location` (optional)
- `status` (optional: active, maintenance, decommissioned)
- `search` (optional: search by name or serial number)

#### GET /equipment/:id
Get equipment details by ID.

#### POST /equipment
Create new equipment. (Admin/Manager only)

**Request:**
```json
{
  "name": "Lab Computer 1",
  "type": "computer",
  "location": "Lab A",
  "manufacturer": "Dell",
  "model": "OptiPlex 7090",
  "serialNumber": "SN123456",
  "safetyRiskLevel": "low"
}
```

#### PUT /equipment/:id
Update equipment. (Admin/Manager only)

#### DELETE /equipment/:id
Decommission equipment. (Admin only)

### Sensors

#### GET /equipment/:equipmentId/sensors
Get sensor configurations for equipment.

#### POST /equipment/:equipmentId/sensors
Create sensor configuration. (Admin/Manager only)

**Request:**
```json
{
  "sensorType": "temperature",
  "sensorName": "CPU Temperature",
  "unit": "°C",
  "minThreshold": 0,
  "maxThreshold": 85,
  "criticalMin": -10,
  "criticalMax": 95,
  "samplingRateHz": 1.0
}
```

#### PUT /sensors/:id
Update sensor configuration. (Admin/Manager only)

#### DELETE /sensors/:id
Delete sensor configuration. (Admin/Manager only)

#### POST /sensors/ingest
Bulk ingest sensor data.

**Request:**
```json
{
  "readings": [
    {
      "equipmentId": "uuid",
      "sensorId": "uuid",
      "value": 75.5,
      "quality": "good",
      "timestamp": "2024-01-15T10:30:00Z"
    }
  ]
}
```

#### GET /sensors/readings
Query sensor readings with filters.

**Query Parameters:**
- `equipmentId` (optional)
- `sensorId` (optional)
- `startTime` (optional)
- `endTime` (optional)
- `limit` (default: 1000)

#### GET /sensors/latest/:equipmentId
Get latest sensor readings for equipment.

### Predictions

#### GET /predictions
List predictions with filtering.

**Query Parameters:**
- `equipmentId` (optional)
- `minProbability` (optional)
- `page` (default: 1)
- `limit` (default: 20)

#### GET /predictions/:id
Get prediction details by ID.

#### GET /equipment/:equipmentId/predictions
Get latest predictions for equipment.

#### GET /predictions/high-risk
Get high-risk predictions (failure probability > 0.7).

### Alerts

#### GET /alerts
List alerts with filtering.

**Query Parameters:**
- `equipmentId` (optional)
- `severity` (optional: info, warning, error, critical)
- `acknowledged` (optional: true, false)
- `page` (default: 1)
- `limit` (default: 20)

#### GET /alerts/:id
Get alert details by ID.

#### POST /alerts/:id/acknowledge
Acknowledge an alert.

#### POST /alerts/:id/resolve
Resolve an alert. (Admin/Manager/Technician only)

#### GET /alerts/stats/unacknowledged
Get count of unacknowledged alerts by severity.

### Maintenance Tasks

#### GET /tasks
List tasks with filtering.

**Query Parameters:**
- `equipmentId` (optional)
- `assignedTo` (optional)
- `status` (optional: pending, scheduled, in_progress, completed, cancelled)
- `priority` (optional: low, medium, high, critical)
- `page` (default: 1)
- `limit` (default: 20)

#### GET /tasks/:id
Get task details by ID.

#### POST /tasks
Create new task. (Admin/Manager/Technician only)

**Request:**
```json
{
  "equipmentId": "uuid",
  "predictionId": "uuid",
  "title": "Replace cooling fan",
  "description": "CPU temperature exceeding threshold",
  "priority": "high",
  "assignedTo": "uuid",
  "scheduledDate": "2024-01-20T09:00:00Z",
  "estimatedHours": 2.0
}
```

#### PUT /tasks/:id
Update task. (Admin/Manager/Technician only)

#### DELETE /tasks/:id
Delete task. (Admin/Manager only)

#### GET /tasks/overdue
Get overdue tasks.

## Error Responses

All errors follow this format:

```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": {},
    "timestamp": "2024-01-15T10:30:00Z"
  }
}
```

### Common Error Codes

- `UNAUTHORIZED` (401): Missing or invalid authentication
- `FORBIDDEN` (403): Insufficient permissions
- `NOT_FOUND` (404): Resource not found
- `VALIDATION_ERROR` (400): Invalid request data
- `INTERNAL_ERROR` (500): Server error

## Rate Limiting

- 100 requests per minute per user
- Returns 429 status with `Retry-After` header when exceeded

## Pagination

Paginated responses include:

```json
{
  "success": true,
  "data": [...],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```


## User Management Endpoints

### List Users
```http
GET /api/v1/users
```

Query Parameters:
- `page` (number, optional): Page number (default: 1)
- `limit` (number, optional): Items per page (default: 50)
- `role` (string, optional): Filter by role (admin, manager, technician, viewer)
- `isActive` (boolean, optional): Filter by active status

### Get User
```http
GET /api/v1/users/:id
```

### Create User (Admin Only)
```http
POST /api/v1/users
```

Body:
```json
{
  "email": "user@example.com",
  "password": "password123",
  "firstName": "John",
  "lastName": "Doe",
  "role": "technician"
}
```

### Update User
```http
PUT /api/v1/users/:id
```

Body:
```json
{
  "email": "newemail@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "role": "manager",
  "isActive": true
}
```

### Change Password
```http
POST /api/v1/users/:id/change-password
```

Body:
```json
{
  "currentPassword": "oldpassword",
  "newPassword": "newpassword123"
}
```

### Delete User (Admin Only)
```http
DELETE /api/v1/users/:id
```

### Get User Statistics (Admin Only)
```http
GET /api/v1/users/stats/overview
```

Returns:
```json
{
  "data": {
    "total_users": 25,
    "active_users": 23,
    "admins": 2,
    "managers": 5,
    "technicians": 15,
    "viewers": 3,
    "active_last_week": 20
  }
}
```

## Analytics Endpoints

### Dashboard Overview
```http
GET /api/v1/analytics/dashboard
```

Returns comprehensive dashboard statistics including equipment counts, alerts, predictions, and tasks.

### Equipment Health Trends
```http
GET /api/v1/analytics/equipment-health?days=30
```

Query Parameters:
- `days` (number, optional): Number of days to analyze (default: 30)

### Alert Trends
```http
GET /api/v1/analytics/alert-trends?days=30
```

Returns alert statistics by severity and response times over time.

### Maintenance Costs
```http
GET /api/v1/analytics/maintenance-costs?startDate=2026-01-01&endDate=2026-03-01
```

Query Parameters:
- `startDate` (string, optional): Start date (ISO format)
- `endDate` (string, optional): End date (ISO format)

### Downtime Analysis
```http
GET /api/v1/analytics/downtime?days=30
```

Returns equipment downtime statistics and costs.

### Prediction Accuracy
```http
GET /api/v1/analytics/prediction-accuracy
```

Returns ML model accuracy metrics and prediction statistics.

### Equipment Distribution
```http
GET /api/v1/analytics/equipment-distribution
```

Returns equipment counts by type and status.

### Failure Mode Analysis
```http
GET /api/v1/analytics/failure-modes?days=30
```

Returns most common failure modes and their occurrence rates.

### Technician Performance
```http
GET /api/v1/analytics/technician-performance?days=30
```

Returns performance metrics for all technicians.

### ROI Calculation
```http
GET /api/v1/analytics/roi?days=30
```

Returns return on investment metrics including prevented failures and cost savings.

### Sensor Statistics
```http
GET /api/v1/analytics/sensor-stats?equipmentId=uuid&days=7
```

Query Parameters:
- `equipmentId` (string, optional): Filter by equipment
- `days` (number, optional): Number of days (default: 7)

## Report Generation Endpoints

### Generate Report
```http
POST /api/v1/reports/generate
```

Body:
```json
{
  "reportType": "equipment_health",
  "startDate": "2026-01-01",
  "endDate": "2026-03-01",
  "equipmentIds": ["uuid1", "uuid2"],
  "format": "json"
}
```

Report Types:
- `equipment_health`: Equipment health status report
- `maintenance_summary`: Maintenance tasks summary
- `alert_summary`: Alerts and response times
- `cost_analysis`: Cost breakdown by type and month
- `prediction_accuracy`: ML prediction accuracy metrics
- `downtime_analysis`: Equipment downtime analysis

Formats:
- `json`: JSON response (default)
- `csv`: CSV file download

### List Reports
```http
GET /api/v1/reports?page=1&limit=20&reportType=equipment_health
```

Query Parameters:
- `page` (number, optional): Page number
- `limit` (number, optional): Items per page
- `reportType` (string, optional): Filter by report type

### Get Report
```http
GET /api/v1/reports/:id
```

Returns the full report including data.

### Delete Report
```http
DELETE /api/v1/reports/:id
```

Only admins or report creator can delete.

### Export Report
```http
GET /api/v1/reports/:id/export?format=csv
```

Query Parameters:
- `format` (string, optional): Export format (json or csv)

Downloads the report in the specified format.

## Summary

Total API Endpoints: **70+**

- Authentication: 3 endpoints
- Equipment: 5 endpoints
- Sensors: 7 endpoints
- Predictions: 4 endpoints
- Alerts: 5 endpoints
- Tasks: 6 endpoints
- Users: 7 endpoints (NEW!)
- Analytics: 11 endpoints (NEW!)
- Reports: 5 endpoints (NEW!)
- Health: 2 endpoints

All endpoints require authentication except `/health` and `/ready`.

Role-based access control is enforced on sensitive operations.
