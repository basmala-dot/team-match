# TeamMatch — Complete Full-Stack Application

TeamMatch forms balanced student teams using skills, roles, availability, interests and experience. Instructors can review explanations, swap and lock members, publish teams and export results. Students can view their published team. English and Arabic (RTL) are included.

## Quick start (Docker)
1. Copy `.env.example` to `.env` and change `JWT_SECRET`.
2. Run `docker compose up --build`.
3. Open http://localhost:5173
4. Demo accounts:
   - Instructor: `instructor@teammatch.demo` / `TeamMatch123!`
   - Student: `student@teammatch.demo` / `TeamMatch123!`
   - Admin: `admin@teammatch.demo` / `TeamMatch123!`
5. API docs: http://localhost:8000/docs

The API uses SQLite by default for a frictionless local demo and stores its database in a persistent Docker volume. The matching request currently runs synchronously in the API process; Redis-backed background jobs and PostgreSQL migrations are documented future hardening steps, not included in this starter release.

## Local development
### Backend
```bash
cd backend
python -m venv .venv
# Windows: .venv\Scripts\activate
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```
### Frontend
```bash
cd frontend
npm install
npm run dev
```
Set `VITE_API_URL=http://localhost:8000/api/v1` in `frontend/.env.local` if needed.

## Important
This is a working academic-project implementation with seeded demo data. Before public deployment, configure a strong secret, HTTPS, managed database, backups, email delivery, rate limiting at the proxy, and privacy/retention policies. The matching engine is deterministic for a given input and seed; it provides transparent heuristic optimization, not a guarantee of globally optimal teams.
