@echo off
echo ========================================
echo Building Sahayak AI Docker Images
echo ========================================
echo.
echo This will build all Docker images without starting services
echo.

docker-compose build --no-cache

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo ✅ Docker images built successfully!
    echo ========================================
    echo.
    echo Images created:
    echo - sahayak-backend
    echo - sahayak-agent
    echo - sahayak-frontend
    echo.
    echo To start services:
    echo   docker-compose up -d
    echo.
    echo Or use:
    echo   start-docker.bat
    echo ========================================
) else (
    echo.
    echo ❌ Failed to build Docker images
    echo Please check the error messages above
    echo.
)

pause
