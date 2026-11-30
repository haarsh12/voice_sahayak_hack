@echo off
echo ========================================
echo Sahayak AI - Docker Setup Validator
echo ========================================
echo.

set ERRORS=0

echo Checking Docker installation...
docker --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Docker not found. Please install Docker Desktop.
    set /a ERRORS+=1
) else (
    echo ✅ Docker is installed
)

echo.
echo Checking Docker Compose...
docker-compose --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Docker Compose not found.
    set /a ERRORS+=1
) else (
    echo ✅ Docker Compose is installed
)

echo.
echo Checking required files...

if exist "docker-compose.yml" (
    echo ✅ docker-compose.yml found
) else (
    echo ❌ docker-compose.yml missing
    set /a ERRORS+=1
)

if exist "Dockerfile.backend" (
    echo ✅ Dockerfile.backend found
) else (
    echo ❌ Dockerfile.backend missing
    set /a ERRORS+=1
)

if exist "Dockerfile.frontend" (
    echo ✅ Dockerfile.frontend found
) else (
    echo ❌ Dockerfile.frontend missing
    set /a ERRORS+=1
)

if exist "Dockerfile.agent" (
    echo ✅ Dockerfile.agent found
) else (
    echo ❌ Dockerfile.agent missing
    set /a ERRORS+=1
)

if exist "backend\.env" (
    echo ✅ backend/.env found
) else (
    echo ⚠️  backend/.env not found (copy from .env.example)
    set /a ERRORS+=1
)

if exist "backend\project-d8fe05cb-90bb-4815-aca-c79b84dcbad5.json" (
    echo ✅ Google Cloud credentials found
) else (
    echo ⚠️  Google Cloud credentials not found in backend/
    echo    Place your GCP service account JSON file in backend/
)

echo.
echo Checking port availability...
netstat -ano | findstr ":80 " >nul
if %ERRORLEVEL% EQU 0 (
    echo ⚠️  Port 80 is in use (frontend)
    echo    Stop the service using port 80 before starting Docker
) else (
    echo ✅ Port 80 is available
)

netstat -ano | findstr ":8000 " >nul
if %ERRORLEVEL% EQU 0 (
    echo ⚠️  Port 8000 is in use (backend)
    echo    Stop the service using port 8000 before starting Docker
) else (
    echo ✅ Port 8000 is available
)

echo.
echo Checking Docker daemon...
docker info >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Docker daemon is not running
    echo    Please start Docker Desktop
    set /a ERRORS+=1
) else (
    echo ✅ Docker daemon is running
)

echo.
echo ========================================
if %ERRORS% EQU 0 (
    echo ✅ All checks passed!
    echo.
    echo You are ready to start Sahayak AI with Docker.
    echo Run: start-docker.bat
) else (
    echo ❌ Found %ERRORS% issue(s)
    echo.
    echo Please fix the issues above before starting Docker.
)
echo ========================================
echo.

pause
