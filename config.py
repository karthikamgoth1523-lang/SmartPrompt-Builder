import os
from dotenv import load_dotenv

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
load_dotenv(os.path.join(BASE_DIR, ".env"))


def _db_path():
    p = os.getenv("DATABASE_PATH", "promptbridge.db")
    return p if os.path.isabs(p) else os.path.join(BASE_DIR, p)


class Config:
    # LLM_API_KEY is accepted too, because earlier PromptBridge versions used that name.
    GEMINI_API_KEY = (os.getenv("GEMINI_API_KEY") or os.getenv("LLM_API_KEY") or "").strip()
    GEMINI_MODEL = os.getenv("GEMINI_MODEL", "gemini-2.5-flash")
    DATABASE_PATH = _db_path()
    FRONTEND_ORIGIN = os.getenv("FRONTEND_ORIGIN", "http://localhost:5173")
    RATE_LIMIT = os.getenv("RATE_LIMIT", "30 per hour")
    MAX_CONTENT_LENGTH = 5 * 1024 * 1024  # 5 MB uploads
    FRONTEND_DIST = os.path.join(BASE_DIR, "..", "frontend", "dist")
