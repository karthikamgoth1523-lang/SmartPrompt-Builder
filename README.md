# PromptBridge Complete

One project that combines five earlier builds:

| Source zip | What it contributed |
|---|---|
| `PromptBridge.zip` (React + Flask blueprint) | React/Vite/Tailwind UI, Flask app factory, Gemini structured analysis, professional requirement + blueprint, 60/40 rule+AI quality score with breakdown, clarification questions, prompt versions, file upload (PDF/DOCX/TXT), history (open/delete), 14-tool AI directory + recommender, rate limiting, health check |
| `PromptBridge_Final.zip` | Voice input, six modes (Student, Professional, Research, Creative, Interview, Other), saved prompts, offline fallback engine, SQLite |
| `PromptBridge_Multiple_Prompt_Choice.zip` | 4 prompt approaches per mode, choose-one flow |
| `PromptBridge_FIXED_4_Prompt_Options.zip` | Guaranteed 4 options (offline engine always runs first, Gemini only enhances), 5-stage progress bar, Settings page, extra tool suggestions |
| `ai-text-improver-source.zip` | Text Improver page: 6 tones (Friendly, Formal, Simple, Angry, Sarcastic, Neutral), 1000-char counter, copy button |

## Run (Windows)
Double-click `start.bat` (needs Python 3.10+ and Node.js LTS), then open http://127.0.0.1:5000

## Run (macOS / Linux)
`./start.sh`

## Developer mode (hot reload)
`start-dev.bat`, then open http://localhost:5173

## Gemini key (optional for Prompt Builder, required for Text Improver)
Edit `backend/.env` (created from `.env.example`):
```
GEMINI_API_KEY=your_new_key_here
GEMINI_MODEL=gemini-2.5-flash
```
Restart the server afterwards. Keep the key only in `.env`.

## Layout
```
backend/   Flask API  (run.py, app/routes.py, app/services/*, SQLite file created on first run)
frontend/  React UI   (src/pages: Dashboard, History, Saved, Tools, TextImprover, Settings)
```
Do not run uvicorn or any older `main.py` alongside this project.

## Notes on the merge
- The Text Improver used a Supabase edge function + Lovable AI gateway. It now runs inside Flask through Gemini with the same tone prompts, so no Supabase account is needed.
- Flask-SQLAlchemy, Flask-Limiter were replaced by the standard library (sqlite3 + a small rate limiter) to avoid install conflicts. Behaviour is the same (default 30 requests per hour per endpoint, set `RATE_LIMIT` in `.env`).
