# data_layer

SQLAlchemy 2.0 access layer used by the backend.

- `database.py`: `DATABASE_URL` (default `database/teammatch.db`), `engine`, `SessionLocal`, `Base`, `get_db()` (one session per request).
- `models.py`: `User, Course, Enrollment, Profile, Team, TeamMember, AuditLog`.
- Skills, availability, interests and weights are stored as JSON text columns.
- No migrations tool yet: tables are created with `Base.metadata.create_all` on API startup. If you change a model, update `sql/schema.sql` and rebuild the DB.
