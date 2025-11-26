# Task Tracker API

A RESTful API built with Ruby on Rails for managing tasks.

## Ruby Version

- Ruby 3.3.1
- Rails 8.0.1

## System Dependencies

- SQLite3 (>= 2.1)
- Bundler

## Project Setup

### 1. Install Dependencies

```bash
bundle install
```

### 2. Database Setup

Create and migrate the database:

```bash
rails db:create
rails db:migrate
```

### 3. Load Sample Data (Optional)

Populate the database with example tasks:

```bash
rails db:seed
```

## Running the Application

Start the Rails server on port 5000:

```bash
rails server
```

The API will be available at: `http://localhost:5000`

## API Endpoints

### Create a Task

**POST** `/tasks`

**Request Body:**
```json
{
  "task": {
    "description": "Buy groceries"
  }
}
```

**Response:** `201 Created`
```json
{
  "id": 1,
  "description": "Buy groceries",
  "created_at": "2024-11-26T06:31:08.000Z",
  "updated_at": "2024-11-26T06:31:08.000Z"
}
```

### Get All Tasks

**GET** `/tasks`

**Response:** `200 OK`
```json
[
  {
    "id": 3,
    "description": "Setup CI/CD pipeline",
    "created_at": "2024-11-26T06:31:10.000Z",
    "updated_at": "2024-11-26T06:31:10.000Z"
  },
  {
    "id": 2,
    "description": "Write unit tests",
    "created_at": "2024-11-26T06:31:09.000Z",
    "updated_at": "2024-11-26T06:31:09.000Z"
  },
  {
    "id": 1,
    "description": "Buy groceries",
    "created_at": "2024-11-26T06:31:08.000Z",
    "updated_at": "2024-11-26T06:31:08.000Z"
  }
]
```

*Note: Tasks are returned ordered by creation time (newest first).*

## Testing

### Run All Tests

```bash
bundle exec rspec
```

### Run Specific Test Files

```bash
# Model tests
bundle exec rspec spec/models/task_spec.rb

# Request tests
bundle exec rspec spec/requests/tasks_spec.rb
```

## Database Schema

**Task Model:**
- `id`: integer (primary key)
- `description`: string (required, not null)
- `created_at`: datetime
- `updated_at`: datetime

## Configuration

- **Port:** 5000 (configured in `config/puma.rb`)
- **Database:** SQLite3 (configured in `config/database.yml`)
- **CORS:** Enabled for `localhost:3000` and `127.0.0.1:3000` (React frontend)

### CORS Configuration

The API is configured to accept cross-origin requests from:
- `http://localhost:3000` 
- `http://127.0.0.1:3000`

This allows your React frontend to communicate with the API without CORS errors. The configuration is in `config/initializers/cors.rb`.

## Testing with cURL

### Create a task:
```bash
curl -X POST http://localhost:5000/tasks \
  -H "Content-Type: application/json" \
  -d '{"task":{"description":"Test task"}}'
```

### Get all tasks:
```bash
curl http://localhost:5000/tasks
```
