# Quick Start Guide - Running Wajha Backend with Docker

## Prerequisites
- Docker Desktop installed
- Git (optional)

## Steps to Run

### 1. Prepare Environment
```bash
cd backend

# Copy environment file
copy env.docker.example .env

# Edit .env and add your APP_KEY (32 random characters)
# Or generate one if you have PHP/Laravel installed:
# php artisan key:generate
```

### 2. Start Docker Containers
```bash
# Build and start all services (MySQL + Laravel App + Redis)
docker-compose up -d --build

# Watch the logs
docker-compose logs -f app
```

### 3. Run Database Migrations
```bash
# Once containers are running, execute migrations
docker-compose exec app php artisan migrate

# Optional: Seed database
docker-compose exec app php artisan db:seed
```

### 4. Access Your API
- **API URL**: http://localhost:8000
- **Test endpoint**: http://localhost:8000/api/health

## Common Commands

```bash
# Stop containers
docker-compose down

# View logs
docker-compose logs -f

# Run artisan command
docker-compose exec app php artisan [command]

# Access MySQL
docker-compose exec mysql mysql -u wajha_user -psecret wajha

# Clear cache
docker-compose exec app php artisan cache:clear
```

## Troubleshooting

### Port already in use?
Edit `.env` and change:
```
APP_PORT=8080  # Change from 8000
```

### Can't connect from Flutter app?
1. Find your computer's local IP:
   ```bash
   ipconfig  # Windows
   ```
2. Update Flutter app base URL:
   ```dart
   'http://YOUR_LOCAL_IP:8000'
   ```

## Full Documentation
See `README_DOCKER.md` for complete documentation.

