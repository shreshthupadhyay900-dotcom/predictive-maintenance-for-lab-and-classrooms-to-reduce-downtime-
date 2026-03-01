@echo off
echo ========================================
echo TROUBLESHOOTING WHITE SCREEN
echo ========================================
echo.

echo Step 1: Checking if server is running...
netstat -ano | findstr :3000
if %errorlevel% equ 0 (
    echo [OK] Server is running on port 3000
) else (
    echo [ERROR] No server on port 3000
    echo.
    echo SOLUTION: Run start.bat first
    pause
    exit
)
echo.

echo Step 2: Testing connection...
curl -s -o nul -w "%%{http_code}" http://localhost:3000 > temp.txt
set /p STATUS=<temp.txt
del temp.txt

if "%STATUS%"=="200" (
    echo [OK] Server responds with 200 OK
) else if "%STATUS%"=="000" (
    echo [ERROR] Cannot connect to server
    echo.
    echo SOLUTION: Make sure start.bat is running
    pause
    exit
) else (
    echo [WARNING] Server responds with: %STATUS%
)
echo.

echo Step 3: Opening test page...
start test-page.html
echo.

echo Step 4: Opening browser...
timeout /t 2 /nobreak > nul
start http://localhost:3000
echo.

echo ========================================
echo WHAT TO CHECK:
echo ========================================
echo 1. Do you see content in test-page.html?
echo    YES = Browser works
echo    NO = Browser issue
echo.
echo 2. Do you see content on localhost:3000?
echo    YES = Everything works!
echo    NO = See solutions below
echo.
echo ========================================
echo SOLUTIONS FOR WHITE SCREEN:
echo ========================================
echo.
echo Solution 1: Wait longer
echo   - Server might still be starting
echo   - Look for "Ready" message in terminal
echo.
echo Solution 2: Clear browser cache
echo   - Press Ctrl+Shift+Delete
echo   - Clear cached files
echo   - Try again
echo.
echo Solution 3: Try different URL
echo   - http://localhost:3000/login
echo   - http://localhost:3000/dashboard
echo.
echo Solution 4: Check browser console
echo   - Press F12
echo   - Look for red errors
echo   - Share the error message
echo.
echo Solution 5: Use demo.html
echo   - Just double-click demo.html
echo   - Shows complete UI
echo   - No server needed
echo.
echo ========================================
pause
