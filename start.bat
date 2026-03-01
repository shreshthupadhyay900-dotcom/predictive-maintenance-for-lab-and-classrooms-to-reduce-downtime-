@echo off
echo ========================================
echo Starting Predictive Maintenance System
echo ========================================
echo.

echo Cleaning cache...
if exist frontend\.next (
    rmdir /s /q frontend\.next
    echo Cache cleaned
) else (
    echo No cache to clean
)
echo.

echo Checking dependencies...
if exist frontend\node_modules (
    echo Dependencies OK
) else (
    echo Installing dependencies...
    cd frontend
    call npm install
    cd ..
)
echo.

echo Starting frontend server...
echo.
echo URL: http://localhost:3000
echo Login: admin@predictivemaintenance.com
echo Password: admin123
echo.
echo Wait for 'Ready' message, then open the URL above
echo Press Ctrl+C to stop
echo.

cd frontend
npm run dev
