# backend

FastAPI service: auth (JWT + bcrypt), role checks (`allow(...)`), course/student/team endpoints, the matching algorithm (`app/matcher.py`) and CSV import/export.

- `app/main.py` routes · `app/schemas.py` Pydantic models · `app/security.py` auth · `app/matcher.py` scoring + team generation
- Depends on the sibling `data_layer/` package (`app/__init__.py` adds the repo root to `sys.path` locally; the Dockerfile copies it next to `app/`).
- Run: `uvicorn app.main:app --reload --port 8000` · Tests: `pytest`
- Docker: build from the **repo root** (`docker build -f backend/Dockerfile .`) so `data_layer/` is included.
- Env vars: `JWT_SECRET`, `DATABASE_URL`, `ACCESS_TOKEN_MINUTES`, `CORS_ORIGINS`.
