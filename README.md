# TransitLanka — AI-Powered Unified CTB & Private Bus Smart Transportation Platform

TransitLanka is a full-stack smart public transit platform for Sri Lanka that unifies **SLTB (CTB)** and **Private** bus fleets with zero-bias AI timetable scheduling, live onboard crowd telemetry, role-isolated portals, official PDF timetable exports, and a Gemini-powered AI Travel Assistant.

---

## Architecture

- **Frontend (`frontend/`)**: Next.js 15 (App Router), TypeScript, Tailwind CSS, `lucide-react`, `jspdf`, `jspdf-autotable`
- **Backend (`backend/`)**: Python FastAPI, Pydantic v2, SQLAlchemy 2.0, `pymysql`, Google `google-genai` SDK
- **Database (`database/`)**: MySQL 8.0 (`buses`, `staff`, `timetable_slots`, `platform_settings`) with automatic idempotent seeding on FastAPI startup

---

## 1. MySQL Database Setup

Create the `transitlanka` database in MySQL:

```sql
CREATE DATABASE IF NOT EXISTS transitlanka
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
```

Or run the included SQL script:

```bash
mysql -u root -p < database/init.sql
```

Tables (`buses`, `staff`, `timetable_slots`, `platform_settings`) and all **13 default buses**, **8 default staff members**, and **initial fair timetables** for Routes `138`, `01`, `02`, and `120` are automatically created and seeded idempotently when the FastAPI server starts.

---

## 2. Backend Setup (`backend/`)

1. Copy the environment template:
   ```bash
   cp backend/.env.example backend/.env
   ```
2. Edit `backend/.env` with your MySQL credentials and Google Gemini API key:
   ```env
   DATABASE_URL=mysql+pymysql://root:your_mysql_password@localhost:3306/transitlanka?charset=utf8mb4
   GEMINI_API_KEY=your_gemini_api_key_here
   GEMINI_MODEL=gemini-2.5-flash
   ADMIN_SECRET_KEY=change-this-secret-in-production
   ADMIN_CREDENTIALS=admin@transitlanka.lk:admin123,admin:admin123
   CORS_ORIGINS=http://localhost:3000,http://127.0.0.1:3000
   ```
   > **Note:** If `GEMINI_API_KEY` is omitted or unreachable, TransitLanka automatically falls back to its deterministic fair scheduler and local Sri Lankan multi-leg route assistant so every feature works offline/without interruption.

3. Install dependencies and start FastAPI:
   ```bash
   cd backend
   python -m venv .venv
   # Windows: .venv\Scripts\activate
   # macOS/Linux: source .venv/bin/activate
   pip install -r requirements.txt
   uvicorn main:app --reload --host 0.0.0.0 --port 8000
   ```

---

## 3. Frontend Setup (`frontend/`)

1. Copy the environment template:
   ```bash
   cp frontend/.env.local.example frontend/.env.local
   ```
2. Install Node.js dependencies and run Next.js:
   ```bash
   cd frontend
   npm install
   npm run dev
   ```
3. Open [http://localhost:3000](http://localhost:3000) in your browser.

---

## 4. One-Click Startup Scripts (Windows / Linux / macOS)

- **Windows PowerShell**:
  - `./start-all.ps1` (opens two PowerShell windows for Backend + Frontend)
  - Or individually: `./start-backend.ps1` and `./start-frontend.ps1`
- **macOS / Linux**:
  - `./start-backend.sh`
  - `./start-frontend.sh`

---

## 5. Demo Admin Credentials & Portals

- **Startup Role Selection Screen**: Choose **Passenger**, **Driver / Conductor**, or **Admin Login**.
- **Admin Login Credentials**:
  - Operator ID: `admin@transitlanka.lk` (or `admin`)
  - Security Passcode: `admin123`
- **API Documentation**: Once the backend is running, open [http://localhost:8000/docs](http://localhost:8000/docs).
