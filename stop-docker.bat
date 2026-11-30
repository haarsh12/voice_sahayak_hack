@echo off
echo ========================================
echo Stopping Sahayak AI Docker Services
echo ========================================
echo.

docker-compose down

echo.
echo ✅ All services stopped
echo.
pause
