#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/backend"

if [ ! -f ".env" ]; then
  cp .env.example .env
  echo "Created backend/.env from .env.example. Update DATABASE_URL and GEMINI_API_KEY."
fi

if [ ! -d ".venv" ]; then
  python3 -m venv .venv
fi

.venv/bin/python -m pip install -r requirements.txt
exec .venv/bin/python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
