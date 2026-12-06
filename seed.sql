-- TeamMatch demo data. Demo password for every account: TeamMatch123! (stored as bcrypt hash)
BEGIN TRANSACTION;

-- users (22 rows)
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (1, 'Dr. Sarah Morgan', 'instructor@teammatch.demo', '$2b$12$M2x51CQjFpHeDTmxzIhRc.O6RGh/u3xd.z1aFTjQV4Imq6CjVj5na', 'instructor', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (2, 'System Admin', 'admin@teammatch.demo', '$2b$12$h9rOow5w9kMxS7IGgxWinuQsPz3NmQZZD3rLm/PyiW5rPJDBfJcIi', 'admin', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (3, 'Alex Morgan', 'student@teammatch.demo', '$2b$12$clE9mBSPBtUCcC/1qdqZ4.CjXzeKWx3EHvYmAK8Rt6hrEPsv/Ia4.', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (4, 'Maya Chen', 'student2@teammatch.demo', '$2b$12$VGnbzX41qJee2NCDGoGh9.TlHurmERG4uxNgafa9eOkGHV3hg43AO', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (5, 'Noah Williams', 'student3@teammatch.demo', '$2b$12$7XwAxAqleZJqSRyyULk6D.JO8wYQiUMx7p/gGtcJOB8H24VhMOAGK', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (6, 'Olivia Patel', 'student4@teammatch.demo', '$2b$12$P4IiymOSJEMmPmpOXcvqJee4v3e5cqYaTrqz3Lz4Oex44Lrx5DlY6', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (7, 'Ethan Brooks', 'student5@teammatch.demo', '$2b$12$Bv6VBmQjF8trbjg8EBz4J.WPT9uggcTnhpnkF/o9ytE1VeBZgLMwm', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (8, 'Isabella Garcia', 'student6@teammatch.demo', '$2b$12$r8QiJLn8mddUu/vxzMPnL./kmhFjiPu9qenNfs247PBnJkIqLGUp.', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (9, 'Liam Johnson', 'student7@teammatch.demo', '$2b$12$3bIBmU2bY/UY9dFiMvMqpeeEJEKPhx/cbcekHpHvo5BT1qZ2yTJXC', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (10, 'Amara Okafor', 'student8@teammatch.demo', '$2b$12$v51UScr.opHyH5u3hoGbAuXv24JBq0TrHKxX6QwGfYArEWHiPCema', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (11, 'Lucas Martin', 'student9@teammatch.demo', '$2b$12$kwNllZP0xheAqfeSvrBed.mL4uvdcOIVIJpJpzYW11jGDpYgYiyC6', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (12, 'Sofia Ahmed', 'student10@teammatch.demo', '$2b$12$yBaYkP2Fb9jduL5GU3PstuTrEFtbNvSr4nD3MhVLAx/6Hg2WbKp6a', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (13, 'Daniel Kim', 'student11@teammatch.demo', '$2b$12$lxFGgfiT6h5lO7xvEsm5HejWzKVUU9jzhD4Fqp0Wib39FByscxbJK', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (14, 'Layla Hassan', 'student12@teammatch.demo', '$2b$12$kmeY2AhayF2Uk/4BDAapUenJRd93ge38k.cTrnaztsFbl44ehsfv.', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (15, 'Omar Farouk', 'student13@teammatch.demo', '$2b$12$R7QcsNhLYlWnS4T9dbWmL.CtDtlyjx0Wv8OEC4vp8oOqEu5C/c.x2', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (16, 'Zoe Taylor', 'student14@teammatch.demo', '$2b$12$eIGZ6CdtYtgyytQLfpgMu.qhDk9IB6t1nqQmrBsV4tGsDD6IJjvCi', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (17, 'Adam Wilson', 'student15@teammatch.demo', '$2b$12$ICdSa2odtverShTpvvKgde7fU3.iKVxgHbMqAmA2WBdpX5xy.PSUW', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (18, 'Nour Khaled', 'student16@teammatch.demo', '$2b$12$1OD89/ol2UlOvzC61wp.duaycqJ0rdVBYafD0KDwCHDqDFVjOhhLe', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (19, 'Mia Davis', 'student17@teammatch.demo', '$2b$12$ZLtwr.3g/HYZyCuxDjTA7eWHqAqUSHwbSNQkMqjtIEGg5WS2Ig5cq', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (20, 'Youssef Ali', 'student18@teammatch.demo', '$2b$12$KW8b1eEqqIHvSuSh.sCW2.xdDMpZWVxDwTngH8XG.hcmrYO3lnJkO', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (21, 'Hana Saleh', 'student19@teammatch.demo', '$2b$12$IOF7sZIscXoQL4ATtwePOeXnqmHNOTCsCIYQ6JHgqNvBX9F7B5LtS', 'student', 'en');
INSERT INTO users (id, name, email, password_hash, role, language) VALUES (22, 'Ryan Clark', 'student20@teammatch.demo', '$2b$12$T/zcLsGhO6OLwDSpVyDNI.TWzDCtUL6oe6PWGExVtcL9Vz2NGwPuO', 'student', 'en');

-- profiles (20 rows)
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (1, 3, 'Frontend', 1, '{"Python": 4, "SQL": 2, "Figma": 3, "Communication": 2, "React": 3}', '["Mon-10", "Mon-14", "Tue-10", "Tue-14", "Wed-10", "Wed-14", "Thu-10", "Thu-14", "Sun-10", "Sun-14"]', '["Web", "Research", "Data", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (2, 4, 'Backend', 2, '{"JavaScript": 2, "SQL": 3, "Testing": 2, "Communication": 3, "Analytics": 4}', '["Mon-10", "Mon-12", "Tue-10", "Tue-12", "Wed-10", "Wed-12", "Thu-10", "Thu-12", "Sun-10", "Sun-12"]', '["AI", "Web", "Design", "Data"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (3, 5, 'Data', 3, '{"Python": 2, "JavaScript": 3, "Figma": 2, "Testing": 3, "React": 4, "Analytics": 3}', '["Mon-12", "Mon-14", "Tue-12", "Tue-14", "Wed-12", "Wed-14", "Thu-12", "Thu-14", "Sun-12", "Sun-14"]', '["AI", "Research", "Design", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (4, 6, 'Design', 4, '{"Python": 3, "SQL": 2, "Figma": 3, "Communication": 4, "React": 3}', '["Mon-10", "Mon-14", "Tue-10", "Tue-14", "Wed-10", "Wed-14", "Thu-10", "Thu-14", "Sun-10", "Sun-14"]', '["Web", "Research", "Data", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (5, 7, 'QA', 5, '{"JavaScript": 2, "SQL": 3, "Testing": 4, "Communication": 3, "Analytics": 2}', '["Mon-10", "Mon-12", "Tue-10", "Tue-12", "Wed-10", "Wed-12", "Thu-10", "Thu-12", "Sun-10", "Sun-12"]', '["AI", "Web", "Design", "Data"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (6, 8, 'Product', 1, '{"Python": 2, "JavaScript": 3, "Figma": 4, "Testing": 3, "React": 2, "Analytics": 4}', '["Mon-12", "Mon-14", "Tue-12", "Tue-14", "Wed-12", "Wed-14", "Thu-12", "Thu-14", "Sun-12", "Sun-14"]', '["AI", "Research", "Design", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (7, 9, 'Backend', 2, '{"Python": 3, "SQL": 4, "Figma": 3, "Communication": 2, "React": 4}', '["Mon-10", "Mon-14", "Tue-10", "Tue-14", "Wed-10", "Wed-14", "Thu-10", "Thu-14", "Sun-10", "Sun-14"]', '["Web", "Research", "Data", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (8, 10, 'Frontend', 3, '{"JavaScript": 4, "SQL": 3, "Testing": 2, "Communication": 4, "Analytics": 2}', '["Mon-10", "Mon-12", "Tue-10", "Tue-12", "Wed-10", "Wed-12", "Thu-10", "Thu-12", "Sun-10", "Sun-12"]', '["AI", "Web", "Design", "Data"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (9, 11, 'Data', 4, '{"Python": 4, "JavaScript": 3, "Figma": 2, "Testing": 4, "React": 2, "Analytics": 3}', '["Mon-12", "Mon-14", "Tue-12", "Tue-14", "Wed-12", "Wed-14", "Thu-12", "Thu-14", "Sun-12", "Sun-14"]', '["AI", "Research", "Design", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (10, 12, 'QA', 5, '{"Python": 3, "SQL": 2, "Figma": 4, "Communication": 2, "React": 3}', '["Mon-10", "Mon-14", "Tue-10", "Tue-14", "Wed-10", "Wed-14", "Thu-10", "Thu-14", "Sun-10", "Sun-14"]', '["Web", "Research", "Data", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (11, 13, 'Frontend', 1, '{"JavaScript": 2, "SQL": 4, "Testing": 2, "Communication": 3, "Analytics": 2}', '["Mon-10", "Mon-12", "Tue-10", "Tue-12", "Wed-10", "Wed-12", "Thu-10", "Thu-12", "Sun-10", "Sun-12"]', '["AI", "Web", "Design", "Data"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (12, 14, 'Backend', 2, '{"Python": 2, "JavaScript": 4, "Figma": 2, "Testing": 3, "React": 2, "Analytics": 3}', '["Mon-12", "Mon-14", "Tue-12", "Tue-14", "Wed-12", "Wed-14", "Thu-12", "Thu-14", "Sun-12", "Sun-14"]', '["AI", "Research", "Design", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (13, 15, 'Data', 3, '{"Python": 4, "SQL": 2, "Figma": 3, "Communication": 2, "React": 3}', '["Mon-10", "Mon-14", "Tue-10", "Tue-14", "Wed-10", "Wed-14", "Thu-10", "Thu-14", "Sun-10", "Sun-14"]', '["Web", "Research", "Data", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (14, 16, 'Design', 4, '{"JavaScript": 2, "SQL": 3, "Testing": 2, "Communication": 3, "Analytics": 4}', '["Mon-10", "Mon-12", "Tue-10", "Tue-12", "Wed-10", "Wed-12", "Thu-10", "Thu-12", "Sun-10", "Sun-12"]', '["AI", "Web", "Design", "Data"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (15, 17, 'QA', 5, '{"Python": 2, "JavaScript": 3, "Figma": 2, "Testing": 3, "React": 4, "Analytics": 3}', '["Mon-12", "Mon-14", "Tue-12", "Tue-14", "Wed-12", "Wed-14", "Thu-12", "Thu-14", "Sun-12", "Sun-14"]', '["AI", "Research", "Design", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (16, 18, 'Product', 1, '{"Python": 3, "SQL": 2, "Figma": 3, "Communication": 4, "React": 3}', '["Mon-10", "Mon-14", "Tue-10", "Tue-14", "Wed-10", "Wed-14", "Thu-10", "Thu-14", "Sun-10", "Sun-14"]', '["Web", "Research", "Data", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (17, 19, 'Backend', 2, '{"JavaScript": 2, "SQL": 3, "Testing": 4, "Communication": 3, "Analytics": 2}', '["Mon-10", "Mon-12", "Tue-10", "Tue-12", "Wed-10", "Wed-12", "Thu-10", "Thu-12", "Sun-10", "Sun-12"]', '["AI", "Web", "Design", "Data"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (18, 20, 'Frontend', 3, '{"Python": 2, "JavaScript": 3, "Figma": 4, "Testing": 3, "React": 2, "Analytics": 4}', '["Mon-12", "Mon-14", "Tue-12", "Tue-14", "Wed-12", "Wed-14", "Thu-12", "Thu-14", "Sun-12", "Sun-14"]', '["AI", "Research", "Design", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (19, 21, 'Data', 4, '{"Python": 3, "SQL": 4, "Figma": 3, "Communication": 2, "React": 4}', '["Mon-10", "Mon-14", "Tue-10", "Tue-14", "Wed-10", "Wed-14", "Thu-10", "Thu-14", "Sun-10", "Sun-14"]', '["Web", "Research", "Data", "Robotics"]');
INSERT INTO profiles (id, user_id, preferred_role, experience, skills, availability, interests) VALUES (20, 22, 'QA', 5, '{"JavaScript": 4, "SQL": 3, "Testing": 2, "Communication": 4, "Analytics": 2}', '["Mon-10", "Mon-12", "Tue-10", "Tue-12", "Wed-10", "Wed-12", "Thu-10", "Thu-12", "Sun-10", "Sun-12"]', '["AI", "Web", "Design", "Data"]');

-- courses (1 rows)
INSERT INTO courses (id, name, code, instructor_id, team_size, required_roles, required_skills, weights, published, created_at) VALUES (1, 'Software Engineering Studio', 'SE-2026', 1, 5, '["Frontend", "Backend", "Data", "Design", "QA"]', '["Python", "JavaScript", "SQL", "Communication"]', '{"roles": 0.3, "skills": 0.25, "overlap": 0.25, "interest": 0.1, "experience": 0.1}', 0, '2026-12-05 17:07:18.543004');

-- enrollments (20 rows)
INSERT INTO enrollments (id, course_id, student_id) VALUES (1, 1, 3);
INSERT INTO enrollments (id, course_id, student_id) VALUES (2, 1, 4);
INSERT INTO enrollments (id, course_id, student_id) VALUES (3, 1, 5);
INSERT INTO enrollments (id, course_id, student_id) VALUES (4, 1, 6);
INSERT INTO enrollments (id, course_id, student_id) VALUES (5, 1, 7);
INSERT INTO enrollments (id, course_id, student_id) VALUES (6, 1, 8);
INSERT INTO enrollments (id, course_id, student_id) VALUES (7, 1, 9);
INSERT INTO enrollments (id, course_id, student_id) VALUES (8, 1, 10);
INSERT INTO enrollments (id, course_id, student_id) VALUES (9, 1, 11);
INSERT INTO enrollments (id, course_id, student_id) VALUES (10, 1, 12);
INSERT INTO enrollments (id, course_id, student_id) VALUES (11, 1, 13);
INSERT INTO enrollments (id, course_id, student_id) VALUES (12, 1, 14);
INSERT INTO enrollments (id, course_id, student_id) VALUES (13, 1, 15);
INSERT INTO enrollments (id, course_id, student_id) VALUES (14, 1, 16);
INSERT INTO enrollments (id, course_id, student_id) VALUES (15, 1, 17);
INSERT INTO enrollments (id, course_id, student_id) VALUES (16, 1, 18);
INSERT INTO enrollments (id, course_id, student_id) VALUES (17, 1, 19);
INSERT INTO enrollments (id, course_id, student_id) VALUES (18, 1, 20);
INSERT INTO enrollments (id, course_id, student_id) VALUES (19, 1, 21);
INSERT INTO enrollments (id, course_id, student_id) VALUES (20, 1, 22);

-- teams (4 rows)
INSERT INTO teams (id, course_id, name, score, run_id) VALUES (5, 1, 'Team 1', 75.8, 1796491341);
INSERT INTO teams (id, course_id, name, score, run_id) VALUES (6, 1, 'Team 2', 75.8, 1796491341);
INSERT INTO teams (id, course_id, name, score, run_id) VALUES (7, 1, 'Team 3', 84.3, 1796491341);
INSERT INTO teams (id, course_id, name, score, run_id) VALUES (8, 1, 'Team 4', 85.7, 1796491341);

-- team_members (20 rows)
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (1, 5, 8, 'Product', 0, 'Role: Product. Strength: Figma. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (2, 5, 7, 'QA', 0, 'Role: QA. Strength: Testing. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (3, 5, 13, 'Frontend', 0, 'Role: Frontend. Strength: SQL. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (4, 5, 4, 'Backend', 0, 'Role: Backend. Strength: Analytics. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (5, 5, 11, 'Data', 0, 'Role: Data. Strength: Python. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (6, 6, 9, 'Backend', 0, 'Role: Backend. Strength: SQL. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (7, 6, 17, 'QA', 0, 'Role: QA. Strength: React. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (8, 6, 18, 'Product', 0, 'Role: Product. Strength: Communication. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (9, 6, 5, 'Data', 0, 'Role: Data. Strength: React. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (10, 6, 3, 'Frontend', 0, 'Role: Frontend. Strength: Python. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (11, 7, 21, 'Data', 0, 'Role: Data. Strength: SQL. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (12, 7, 20, 'Frontend', 0, 'Role: Frontend. Strength: Figma. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (13, 7, 12, 'QA', 0, 'Role: QA. Strength: Figma. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (14, 7, 14, 'Backend', 0, 'Role: Backend. Strength: JavaScript. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (15, 7, 6, 'Design', 0, 'Role: Design. Strength: Communication. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (16, 8, 16, 'Design', 0, 'Role: Design. Strength: Analytics. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (17, 8, 22, 'QA', 0, 'Role: QA. Strength: JavaScript. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (18, 8, 15, 'Data', 0, 'Role: Data. Strength: Python. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (19, 8, 19, 'Backend', 0, 'Role: Backend. Strength: Testing. Shared availability: 5 common slots.');
INSERT INTO team_members (id, team_id, student_id, assigned_role, locked, reason) VALUES (20, 8, 10, 'Frontend', 0, 'Role: Frontend. Strength: JavaScript. Shared availability: 5 common slots.');

-- audit_log (4 rows)
INSERT INTO audit_log (id, actor_id, action, target, details, created_at) VALUES (1, 1, 'matching_generated', '1', '{"seed": 42, "students": 20}', '2026-12-05 17:11:44.329452');
INSERT INTO audit_log (id, actor_id, action, target, details, created_at) VALUES (2, 1, 'published', '1', '{}', '2026-12-05 17:12:09.326172');
INSERT INTO audit_log (id, actor_id, action, target, details, created_at) VALUES (3, 1, 'settings_updated', '1', '{}', '2026-12-05 17:12:42.705174');
INSERT INTO audit_log (id, actor_id, action, target, details, created_at) VALUES (4, 1, 'matching_generated', '1', '{"seed": 42, "students": 20}', '2026-12-05 17:22:21.773104');

COMMIT;
