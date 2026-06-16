@echo off
echo ====================================
echo   Smart Shopper - Production Build
echo ====================================
echo.

echo [1/3] Installing backend dependencies...
cd backend
pip install -r requirements.txt
if %errorlevel% neq 0 exit /b %errorlevel%
cd ..

echo [2/3] Building frontend...
cd frontend
npm install
if %errorlevel% neq 0 exit /b %errorlevel%
npm run build
if %errorlevel% neq 0 exit /b %errorlevel%
cd ..

echo [3/3] Creating run script for production...
(
echo @echo off
echo echo Starting Smart Shopper Backend... 
echo cd /d "%~dp0backend"
echo start "Smart Shopper Backend" cmd /k "python -m uvicorn app.main:app --host 0.0.0.0 --port 8000"
echo echo Backend running at http://localhost:8000
echo.
echo echo Frontend is pre-built. Serve it with:
echo echo   npx serve ../frontend/dist
echo echo   or deploy the frontend/dist folder to any static host.
) > run_prod.bat

echo.
echo ====================================
echo   Build complete!
echo   Frontend build: frontend/dist/
echo   Run: run_prod.bat
echo ====================================
