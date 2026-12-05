# TeamMatch API quick reference

Base URL: `http://localhost:8000/api/v1`  
Authentication: `Authorization: Bearer <JWT>`  
Interactive OpenAPI: `/docs`

| Method | Endpoint | Access | Purpose |
|---|---|---|---|
| POST | `/auth/login` | Public | Issue JWT |
| GET | `/me` | Any signed-in user | Current account |
| GET | `/courses` | Signed-in | List accessible courses |
| POST | `/courses` | Instructor/Admin | Create course |
| GET | `/courses/{id}/students` | Instructor/Admin | Course roster |
| POST | `/courses/{id}/students/import` | Instructor/Admin | Import CSV (`name,email`) |
| GET/PUT | `/courses/{id}/profile` | Student | Read/update own profile |
| PUT | `/courses/{id}/settings` | Instructor/Admin | Update weights and settings |
| POST | `/courses/{id}/matching/runs?seed=42` | Instructor/Admin | Generate teams |
| GET | `/courses/{id}/teams` | Instructor; student after publish | Read team assignments |
| POST | `/teams/{id}/swap` | Instructor/Admin | Swap two unlocked students |
| PUT | `/teams/{id}/members/{student_id}/lock` | Instructor/Admin | Lock/unlock a placement |
| POST | `/courses/{id}/publish?published=true` | Instructor/Admin | Publish/unpublish |
| GET | `/courses/{id}/my-team` | Student | Read own published team |
| GET | `/courses/{id}/export` | Instructor/Admin | Download CSV |
| GET | `/audit` | Instructor/Admin | Read audit trail |

## Matching score

`Fitness = 0.30 Roles + 0.25 Skills + 0.25 Overlap + 0.10 Interest + 0.10 Experience`

Each component is normalized to 0–1. Team scores are displayed as percentages. The engine starts with role-aware greedy assignment and applies deterministic cross-team swap improvements. A fixed seed reproduces the same output for the same input order and profiles.
