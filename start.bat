@echo off
REM PromptBridge Complete - one-click setup and run (Windows)
cd /d "%~dp0"

if not exist backend\venv (
  echo Creating Python virtual environment...
  py -m venv backend\venv
)
call backend\venv\Scripts\activate
python -m pip install -r backend\requirements.txt
if errorlevel 1 goto :fail

if not exist backend\.env copy backend\.env.example backend\.env >nul

where npm >nul 2>nul
if errorlevel 1 (
  echo.
  echo [!] Node.js was not found, so the web interface cannot be built. Install Node.js LTS from https://nodejs.org and run start.bat again.
  goto :fail
)

pushd frontend
if not exist node_modules call npm install
if errorlevel 1 (popd & goto :fail)
if not exist dist call npm run build
if errorlevel 1 (popd & goto :fail)
popd

echo.
echo Open http://127.0.0.1:5000 in your browser. Press Ctrl+C here to stop.
pushd backend
python run.py
popd
pause
exit /b 0

:fail
echo.
echo Setup failed - read the message above.
pause
exit /b 1
