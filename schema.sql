-- TeamMatch schema (SQLite). Generated from database/teammatch.db
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
	id INTEGER NOT NULL, 
	name VARCHAR(120) NOT NULL, 
	email VARCHAR(255) NOT NULL, 
	password_hash VARCHAR(255) NOT NULL, 
	role VARCHAR(20) NOT NULL, 
	language VARCHAR(5) NOT NULL, 
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS audit_log (
	id INTEGER NOT NULL, 
	actor_id INTEGER NOT NULL, 
	action VARCHAR(80) NOT NULL, 
	target VARCHAR(120) NOT NULL, 
	details TEXT NOT NULL, 
	created_at DATETIME NOT NULL, 
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS courses (
	id INTEGER NOT NULL, 
	name VARCHAR(160) NOT NULL, 
	code VARCHAR(40) NOT NULL, 
	instructor_id INTEGER NOT NULL, 
	team_size INTEGER NOT NULL, 
	required_roles TEXT NOT NULL, 
	required_skills TEXT NOT NULL, 
	weights TEXT NOT NULL, 
	published BOOLEAN NOT NULL, 
	created_at DATETIME NOT NULL, 
	PRIMARY KEY (id), 
	UNIQUE (code), 
	FOREIGN KEY(instructor_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS profiles (
	id INTEGER NOT NULL, 
	user_id INTEGER NOT NULL, 
	preferred_role VARCHAR(80) NOT NULL, 
	experience INTEGER NOT NULL, 
	skills TEXT NOT NULL, 
	availability TEXT NOT NULL, 
	interests TEXT NOT NULL, 
	PRIMARY KEY (id), 
	UNIQUE (user_id), 
	FOREIGN KEY(user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS enrollments (
	id INTEGER NOT NULL, 
	course_id INTEGER NOT NULL, 
	student_id INTEGER NOT NULL, 
	PRIMARY KEY (id), 
	FOREIGN KEY(course_id) REFERENCES courses (id), 
	FOREIGN KEY(student_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS teams (
	id INTEGER NOT NULL, 
	course_id INTEGER NOT NULL, 
	name VARCHAR(80) NOT NULL, 
	score FLOAT NOT NULL, 
	run_id INTEGER NOT NULL, 
	PRIMARY KEY (id), 
	FOREIGN KEY(course_id) REFERENCES courses (id)
);

CREATE TABLE IF NOT EXISTS team_members (
	id INTEGER NOT NULL, 
	team_id INTEGER NOT NULL, 
	student_id INTEGER NOT NULL, 
	assigned_role VARCHAR(80) NOT NULL, 
	locked BOOLEAN NOT NULL, 
	reason TEXT NOT NULL, 
	PRIMARY KEY (id), 
	FOREIGN KEY(team_id) REFERENCES teams (id), 
	FOREIGN KEY(student_id) REFERENCES users (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS ix_users_email ON users (email);
