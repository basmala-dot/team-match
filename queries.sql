-- TeamMatch: useful queries (run against database/teammatch.db)

-- 1) Users by role
SELECT role, COUNT(*) AS total FROM users GROUP BY role;

-- 2) Courses with student count and publish status
SELECT c.id, c.code, c.name, c.team_size, c.published, COUNT(e.id) AS students
FROM courses c LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id;

-- 3) Students in a course with their profile
SELECT u.id, u.name, u.email, p.preferred_role, p.experience, p.skills, p.availability, p.interests
FROM enrollments e
JOIN users u ON u.id = e.student_id
LEFT JOIN profiles p ON p.user_id = u.id
WHERE e.course_id = 1
ORDER BY u.name;

-- 4) Team composition (who is in which team, and why)
SELECT t.name AS team, t.score, u.name AS student, tm.assigned_role, tm.locked, tm.reason
FROM teams t
JOIN team_members tm ON tm.team_id = t.id
JOIN users u ON u.id = tm.student_id
WHERE t.course_id = 1
ORDER BY t.name, u.name;

-- 5) Team sizes and average score per course
SELECT t.course_id, COUNT(DISTINCT t.id) AS teams, COUNT(tm.id) AS members, ROUND(AVG(t.score), 1) AS avg_score
FROM teams t LEFT JOIN team_members tm ON tm.team_id = t.id
GROUP BY t.course_id;

-- 6) Best and weakest teams
SELECT name, score FROM teams ORDER BY score DESC;

-- 7) Role distribution per team
SELECT t.name AS team, tm.assigned_role, COUNT(*) AS n
FROM teams t JOIN team_members tm ON tm.team_id = t.id
GROUP BY t.id, tm.assigned_role ORDER BY t.name, n DESC;

-- 8) Locked members
SELECT t.name AS team, u.name AS student
FROM team_members tm JOIN teams t ON t.id = tm.team_id JOIN users u ON u.id = tm.student_id
WHERE tm.locked = 1;

-- 9) Enrolled students without a team (data-quality check)
SELECT u.id, u.name FROM enrollments e
JOIN users u ON u.id = e.student_id
WHERE NOT EXISTS (SELECT 1 FROM team_members tm JOIN teams t ON t.id = tm.team_id
                  WHERE tm.student_id = u.id AND t.course_id = e.course_id);

-- 10) Recent audit trail
SELECT a.created_at, u.name AS actor, a.action, a.target
FROM audit_log a LEFT JOIN users u ON u.id = a.actor_id
ORDER BY a.id DESC LIMIT 20;
