#!/usr/bin/env bash
# PromptBridge Complete - one-command setup and run (macOS / Linux)
set -e
cd "$(dirname "$0")"
[ -d backend/venv ] || python3 -m venv backend/venv
source backend/venv/bin/activate
pip install -r backend/requirements.txt
[ -f backend/.env ] || cp backend/.env.example backend/.env
command -v npm >/dev/null || { echo "Install Node.js LTS first: https://nodejs.org"; exit 1; }
( cd frontend
  [ -d node_modules ] || npm install
  [ -d dist ] || npm run build )
echo "Open http://127.0.0.1:5000"
cd backend && python run.py
