@echo off
REM Developer mode: Flask API on :5000 and Vite hot-reload UI on :5173 (two windows)
cd /d "%~dp0"
if not exist backend\venv py -m venv backend\venv
call backend\venv\Scripts\activate
python -m pip install -r backend\requirements.txt
if not exist backend\.env copy backend\.env.example backend\.env >nul
if not exist frontend\node_modules (pushd frontend & call npm install & popd)
start "PromptBridge API" cmd /k "cd /d %~dp0backend && call venv\Scripts\activate && python run.py"
start "PromptBridge UI" cmd /k "cd /d %~dp0frontend && npm run dev"
echo Open http://localhost:5173
