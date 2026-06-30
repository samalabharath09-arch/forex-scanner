@echo off
echo.
echo ╔══════════════════════════════════════════════════════╗
echo ║   NEXUS — ICT Scanner  NSE + Forex                   ║
echo ║   5 Pillars: RRP · TRP · OB · FVG/MS · IOF          ║
echo ╚══════════════════════════════════════════════════════╝
echo.

where node >nul 2>&1
if %errorlevel% neq 0 (
    echo Node.js not found. Download from https://nodejs.org
    pause & exit /b 1
)

echo Installing server dependencies...
cd server & call npm install --silent & cd ..

echo Installing client dependencies...
cd client & call npm install --silent & cd ..

echo.
echo Backend  : http://localhost:3001
echo Frontend : http://localhost:5173
echo.
echo Open http://localhost:5173 in your browser
echo.

start "NEXUS Backend" cmd /k "node server/index.js"
timeout /t 3 /nobreak >nul
cd client && npx vite --port 5173
