@echo off
echo ========================================
echo Sahayak AI - Docker Deployment Test
echo ========================================
echo.
echo This will test your Docker deployment
echo.

set PASSED=0
set FAILED=0

echo [1/6] Testing Backend Health...
timeout /t 5 /nobreak > nul
curl -s http://localhost:8000/health > nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ Backend is healthy
    set /a PASSED+=1
) else (
    echo ❌ Backend health check failed
    set /a FAILED+=1
)

echo.
echo [2/6] Testing Backend API Docs...
curl -s http://localhost:8000/docs > nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ API documentation is accessible
    set /a PASSED+=1
) else (
    echo ❌ API docs not accessible
    set /a FAILED+=1
)

echo.
echo [3/6] Testing Frontend...
curl -s http://localhost > nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ Frontend is serving
    set /a PASSED+=1
) else (
    echo ❌ Frontend not accessible
    set /a FAILED+=1
)

echo.
echo [4/6] Checking Backend Container...
docker ps --filter "name=sahayak-backend" --filter "status=running" | findstr "sahayak-backend" > nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Backend container is running
    set /a PASSED+=1
) else (
    echo ❌ Backend container not running
    set /a FAILED+=1
)

echo.
echo [5/6] Checking Agent Container...
docker ps --filter "name=sahayak-agent" --filter "status=running" | findstr "sahayak-agent" > nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Agent container is running
    set /a PASSED+=1
) else (
    echo ❌ Agent container not running
    set /a FAILED+=1
)

echo.
echo [6/6] Checking Frontend Container...
docker ps --filter "name=sahayak-frontend" --filter "status=running" | findstr "sahayak-frontend" > nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Frontend container is running
    set /a PASSED+=1
) else (
    echo ❌ Frontend container not running
    set /a FAILED+=1
)

echo.
echo ========================================
echo Test Results: %PASSED%/6 passed
echo ========================================
echo.

if %FAILED% EQU 0 (
    echo 🎉 All tests passed!
    echo.
    echo Your Sahayak AI deployment is working correctly.
    echo.
    echo Access points:
    echo - Frontend: http://localhost
    echo - Backend API: http://localhost:8000
    echo - API Docs: http://localhost:8000/docs
    echo.
    echo Ready for demonstration!
) else (
    echo ⚠️ Some tests failed
    echo.
    echo Check the logs for more details:
    echo   docker-compose logs -f
    echo.
    echo To restart services:
    echo   docker-compose restart
)

echo.
pause
