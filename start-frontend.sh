#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/frontend"

if [ ! -f ".env.local" ]; then
  cp .env.local.example .env.local
  echo "Created frontend/.env.local from .env.local.example."
fi

if [ ! -d "node_modules" ]; then
  npm install
fi

exec npm run dev
