@echo off
echo ====================================
echo   Pushing Smart Shopper to GitHub
echo ====================================
echo.

git add .
if %errorlevel% neq 0 (
    echo Failed to stage files.
    exit /b %errorlevel%
)

echo Enter commit message (or press Enter for default):
set /p msg=
if "%msg%"=="" set msg="Update Smart Shopper"

git commit -m "%msg%"
if %errorlevel% neq 0 exit /b %errorlevel%

echo Pushing to origin/main...
git push origin main
if %errorlevel% neq 0 exit /b %errorlevel%

echo.
echo ====================================
echo   Successfully pushed to GitHub!
echo ====================================
pause
