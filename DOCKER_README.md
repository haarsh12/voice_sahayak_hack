# 🐳 Sahayak AI - Docker Deployment Guide

Complete Docker setup for running Sahayak AI with one command.

## 📋 Prerequisites

1. **Docker Desktop** - [Download here](https://www.docker.com/products/docker-desktop/)
2. **Docker Compose** (included with Docker Desktop)
3. **Google Cloud Credentials** - Place `project-d8fe05cb-90bb-4815-aca-c79b84dcbad5.json` in `backend/` directory

## 🚀 Quick Start (Production Mode)

### Windows:
```bat
start-docker.bat
```

### Linux/Mac:
```bash
docker-compose up --build -d
```

This will start:
- ✅ Backend FastAPI server (port 8000)
- ✅ LiveKit Agent Worker
- ✅ Frontend React App (port 80)

### Access Points:
- **Frontend**: http://localhost
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs

## 🛠️ Development Mode (with hot-reload)

For development with live code reloading:

```bash
docker-compose -f docker-compose.dev.yml up --build
```

This enables:
- Backend hot-reload on code changes
- Frontend Vite dev server with HMR
- Source code mounted as volumes

**Access Points (Dev Mode):**
- Frontend: http://localhost:5173
- Backend: http://localhost:8000

## 📦 Docker Architecture

### Services:

1. **backend** - FastAPI server
   - Image: `sahayak-backend`
   - Port: 8000
   - Health checks enabled
   - Auto-restart on failure

2. **agent** - LiveKit Agent Worker
   - Image: `sahayak-agent`
   - Depends on: backend
   - Handles voice conversations
   - Auto-restart on failure

3. **frontend** - React SPA with Nginx
   - Image: `sahayak-frontend`
   - Port: 80
   - Serves static files
   - Proxies API requests to backend

### Network:
All services communicate via `sahayak-network` bridge network.

## 🔧 Configuration

### Environment Variables

The backend service loads environment variables from `backend/.env`.

**Required variables:**
```env
# LiveKit Configuration
LIVEKIT_URL=wss://your-livekit-url
LIVEKIT_API_KEY=your-api-key
LIVEKIT_API_SECRET=your-api-secret

# Google Cloud Configuration
GOOGLE_APPLICATION_CREDENTIALS=credentials.json
GOOGLE_VERTEX_PROJECT_ID=your-project-id

# Database
DATABASE_URL=postgresql://user:pass@host:5432/db

# Qdrant Vector Store
QDRANT_URL=https://your-qdrant-url
QDRANT_API_KEY=your-api-key

# Gemini LLM
GEMINI_MODEL=gemini-3.5-flash
GEMINI_TEMPERATURE=0.35
```

### Google Cloud Credentials

Place your GCP service account JSON file in:
```
backend/project-d8fe05cb-90bb-4815-aca-c79b84dcbad5.json
```

The Docker container will mount it as `/app/credentials.json`.

## 📝 Common Commands

### Start services:
```bash
docker-compose up -d
```

### Stop services:
```bash
docker-compose down
```

### View logs:
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f agent
docker-compose logs -f frontend
```

### Rebuild after code changes:
```bash
docker-compose up --build -d
```

### Check service status:
```bash
docker-compose ps
```

### Execute commands in containers:
```bash
# Access backend shell
docker-compose exec backend bash

# Run migrations
docker-compose exec backend python -m app.knowledge.cli --reconcile

# Check agent logs
docker-compose exec agent python -c "print('Agent is running')"
```

### Remove all data and restart:
```bash
docker-compose down -v
docker-compose up --build -d
```

## 🐛 Troubleshooting

### Services won't start:
```bash
# Check Docker is running
docker info

# Check logs for errors
docker-compose logs

# Rebuild from scratch
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d
```

### Backend health check failing:
```bash
# Check backend logs
docker-compose logs backend

# Verify environment variables
docker-compose exec backend env | grep -E "LIVEKIT|GOOGLE|DATABASE"

# Test backend manually
curl http://localhost:8000/health
```

### Frontend not loading:
```bash
# Check nginx logs
docker-compose logs frontend

# Verify backend connectivity
docker-compose exec frontend wget -O- http://backend:8000/health
```

### Agent not connecting:
```bash
# Check agent logs
docker-compose logs agent

# Verify LiveKit credentials
docker-compose exec agent python -c "from app.config.settings import get_settings; s=get_settings(); print(f'LiveKit: {s.livekit_url}')"
```

## 🏗️ Building for Production

### Build optimized images:
```bash
docker-compose build --no-cache
```

### Push to registry (optional):
```bash
# Tag images
docker tag sahayak-backend:latest your-registry/sahayak-backend:v1.0
docker tag sahayak-frontend:latest your-registry/sahayak-frontend:v1.0
docker tag sahayak-agent:latest your-registry/sahayak-agent:v1.0

# Push to registry
docker push your-registry/sahayak-backend:v1.0
docker push your-registry/sahayak-frontend:v1.0
docker push your-registry/sahayak-agent:v1.0
```

## 📊 Resource Requirements

**Minimum:**
- CPU: 2 cores
- RAM: 4GB
- Disk: 10GB

**Recommended:**
- CPU: 4+ cores
- RAM: 8GB+
- Disk: 20GB+

## 🔒 Security Notes

1. **Never commit** `.env` files or credentials to Git
2. Use **Docker secrets** for production deployments
3. Enable **HTTPS** with Let's Encrypt in production
4. Configure **firewall rules** for exposed ports
5. Use **non-root users** in containers (already configured)

## 📱 Mobile App

The mobile app (Flutter) is **not Dockerized** as it needs to run on physical devices or emulators. Use the standard Flutter workflow:

```bash
cd sahayak_mobile
flutter run
```

## 🎯 Submission Checklist

For project submission, ensure:

- ✅ Docker Compose file is present
- ✅ All Dockerfiles are included
- ✅ `.dockerignore` excludes unnecessary files
- ✅ `DOCKER_README.md` explains setup
- ✅ Sample `.env.example` provided
- ✅ One-command startup works (`start-docker.bat` or `docker-compose up`)
- ✅ Health checks are configured
- ✅ Services communicate correctly
- ✅ Frontend proxies API requests
- ✅ Documentation is complete

## 📞 Support

For issues or questions about Docker setup:
1. Check logs: `docker-compose logs`
2. Verify configuration in `backend/.env`
3. Ensure Docker Desktop is running
4. Check port availability (80, 8000)

## 📄 License

Same as main project license.
