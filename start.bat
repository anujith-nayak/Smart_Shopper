@echo off
echo ====================================
echo   Smart Shopper - Local Dev Setup
echo ====================================
echo.

echo [1/4] Installing backend dependencies...
cd backend
pip install -r requirements.txt
if %errorlevel% neq 0 exit /b %errorlevel%
cd ..

echo [2/4] Installing frontend dependencies...
cd frontend
npm install
if %errorlevel% neq 0 exit /b %errorlevel%
cd ..

echo [3/4] Starting backend server (http://localhost:8000)...
start "Smart Shopper Backend" cmd /k "cd backend && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

echo [4/4] Starting frontend dev server (http://localhost:5173)...
start "Smart Shopper Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ====================================
echo   Both servers are starting up!
echo   Frontend: http://localhost:5173
echo   Backend:  http://localhost:8000
echo   API docs: http://localhost:8000/docs
echo ====================================
