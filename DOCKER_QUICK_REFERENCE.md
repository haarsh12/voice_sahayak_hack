# 🐳 Docker Quick Reference - Sahayak AI

## 🚀 Essential Commands

### Start Everything
```bash
# Windows
start-docker.bat

# Linux/Mac
docker-compose up --build -d
```

### Stop Everything
```bash
# Windows
stop-docker.bat

# Linux/Mac
docker-compose down
```

### View Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f agent
```

### Check Status
```bash
docker-compose ps
```

### Restart Services
```bash
# All services
docker-compose restart

# Specific service
docker-compose restart backend
```

---

## 🔧 Troubleshooting Commands

### Rebuild Everything
```bash
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d
```

### Access Container Shell
```bash
docker-compose exec backend bash
docker-compose exec frontend sh
```

### Check Container Logs
```bash
# Last 100 lines
docker-compose logs --tail=100 backend

# Follow live
docker-compose logs -f backend
```

### Test Backend Manually
```bash
# Health check
curl http://localhost:8000/health

# API docs
curl http://localhost:8000/docs
```

### Remove All Data
```bash
docker-compose down -v --remove-orphans
docker system prune -a
```

---

## 📊 Service URLs

| Service | URL | Description |
|---------|-----|-------------|
| Frontend | http://localhost | React web app |
| Backend API | http://localhost:8000 | FastAPI server |
| API Docs | http://localhost:8000/docs | Interactive API docs |
| Health Check | http://localhost:8000/health | Backend health status |

---

## 🐛 Common Issues

### Port 80 already in use
```bash
# Windows - Find process using port 80
netstat -ano | findstr ":80"
# Kill the process
taskkill /PID <process_id> /F
```

### Port 8000 already in use
```bash
# Windows - Find process using port 8000
netstat -ano | findstr ":8000"
# Kill the process
taskkill /PID <process_id> /F
```

### Docker daemon not running
```bash
# Start Docker Desktop
# Then verify
docker info
```

### Backend health check failing
```bash
# Check environment variables
docker-compose exec backend env | grep LIVEKIT
docker-compose exec backend env | grep GOOGLE

# View detailed logs
docker-compose logs backend

# Restart backend
docker-compose restart backend
```

### Frontend not loading
```bash
# Check Nginx logs
docker-compose logs frontend

# Test backend connectivity from frontend
docker-compose exec frontend wget -O- http://backend:8000/health

# Restart frontend
docker-compose restart frontend
```

---

## 📝 Configuration

### Environment Variables Location
```
backend/.env          # Backend configuration
```

### Required Services
1. LiveKit (wss://your-project.livekit.cloud)
2. Google Cloud Vertex AI
3. Supabase PostgreSQL
4. Qdrant Vector Store

### Credentials Files
```
backend/.env                           # Environment config
backend/project-xxxxx.json            # GCP credentials
```

---

## 🔍 Monitoring

### Check Service Health
```bash
# Backend
curl http://localhost:8000/health

# All containers
docker-compose ps
```

### View Resource Usage
```bash
docker stats
```

### Check Container Details
```bash
docker inspect sahayak-backend
docker inspect sahayak-frontend
docker inspect sahayak-agent
```

---

## 🎯 Development Mode

### Start Dev Mode (Hot-Reload)
```bash
docker-compose -f docker-compose.dev.yml up --build
```

### Access Points (Dev)
- Frontend: http://localhost:5173 (Vite dev server)
- Backend: http://localhost:8000 (Uvicorn with --reload)

---

## 📦 Build & Push (CI/CD)

### Build Images
```bash
docker-compose build
```

### Tag for Registry
```bash
docker tag sahayak-backend:latest your-registry/sahayak-backend:v1.0
docker tag sahayak-frontend:latest your-registry/sahayak-frontend:v1.0
docker tag sahayak-agent:latest your-registry/sahayak-agent:v1.0
```

### Push to Registry
```bash
docker push your-registry/sahayak-backend:v1.0
docker push your-registry/sahayak-frontend:v1.0
docker push your-registry/sahayak-agent:v1.0
```

---

## 🧪 Testing

### Run Tests Inside Container
```bash
# Backend tests
docker-compose exec backend pytest

# Check Python version
docker-compose exec backend python --version

# Check installed packages
docker-compose exec backend pip list
```

### Automated Deployment Test
```bash
test-docker-deployment.bat
```

---

## 🔒 Security

### Best Practices
- ✅ Never commit `.env` files
- ✅ Never commit credentials JSON files
- ✅ Use `.env.example` as template
- ✅ Rotate secrets regularly
- ✅ Use HTTPS in production
- ✅ Enable firewall rules

### Check for Secrets
```bash
# Search for potential secrets
docker-compose exec backend env | grep -i secret
docker-compose exec backend env | grep -i key
docker-compose exec backend env | grep -i password
```

---

## 📚 Documentation

- **[DOCKER_README.md](DOCKER_README.md)** - Complete Docker guide
- **[SUBMISSION_GUIDE.md](SUBMISSION_GUIDE.md)** - Submission checklist
- **[README.md](README.md)** - Project overview

---

## 🆘 Get Help

### Check Logs First
```bash
docker-compose logs -f
```

### Validate Setup
```bash
validate-docker-setup.bat
```

### Test Deployment
```bash
test-docker-deployment.bat
```

### Common Log Locations
- Backend: `docker-compose logs backend`
- Frontend: `docker-compose logs frontend`
- Agent: `docker-compose logs agent`

---

**Last Updated**: [Current Date]  
**Version**: 0.2.0
