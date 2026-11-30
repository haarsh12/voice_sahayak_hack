@echo off
echo ========================================
echo Sahayak AI - Docker Deployment
echo ========================================
echo.
echo This will start the complete Sahayak AI stack:
echo - Backend FastAPI (port 8000)
echo - LiveKit Agent Worker
echo - Frontend React App (port 80)
echo.
echo Make sure Docker Desktop is running!
echo.
pause

echo.
echo Building and starting services...
echo.

docker-compose up --build -d

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo ✅ Sahayak AI is running!
    echo ========================================
    echo.
    echo Access points:
    echo - Frontend: http://localhost
    echo - Backend API: http://localhost:8000
    echo - API Docs: http://localhost:8000/docs
    echo.
    echo To view logs:
    echo   docker-compose logs -f
    echo.
    echo To stop:
    echo   docker-compose down
    echo.
    echo To rebuild:
    echo   docker-compose up --build
    echo ========================================
) else (
    echo.
    echo ❌ Failed to start Docker services
    echo Please check that Docker Desktop is running
    echo.
)

pause
