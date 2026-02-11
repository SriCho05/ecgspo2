@echo off
echo Initializing Git repository and pushing to GitHub...
echo.

git init
if %errorlevel% neq 0 (
    echo ERROR: Git is not found. Please restart your terminal or add Git to PATH.
    pause
    exit /b 1
)

git add .
git commit -m "Add AD8232 and SpO2 sensor integration with WebUI"
git branch -M main
git remote add origin https://github.com/SriCho05/ecgspo2.git
git push -u origin main

echo.
echo Done! Code pushed to GitHub.
pause
