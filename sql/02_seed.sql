-- Step 3: sample data

INSERT INTO departments (code, label, created_by) VALUES ('CS', 'Computer Science', 'seed');
INSERT INTO departments (code, label, created_by) VALUES ('MATH', 'Mathematics', 'seed');

INSERT INTO students (registration_number, first_name, last_name, email, birth_date, created_by)
VALUES ('STU-2026-0001', 'Awa', 'Kone', 'awa.kone@univ.edu', DATE '2006-03-14', 'seed');
INSERT INTO students (registration_number, first_name, last_name, email, birth_date, created_by)
VALUES ('STU-2026-0002', 'Koffi', 'Yao', 'koffi.yao@univ.edu', DATE '2004-11-02', 'seed');
INSERT INTO students (registration_number, first_name, last_name, email, birth_date, created_by)
VALUES ('STU-2026-0003', 'Mariam', 'Traore', 'mariam.traore@univ.edu', DATE '2007-06-21', 'seed');
INSERT INTO students (registration_number, first_name, last_name, email, birth_date, created_by)
VALUES ('STU-2026-0004', 'Ismael', 'Bamba', 'ismael.bamba@univ.edu', DATE '2005-09-08', 'seed');

INSERT INTO instructors (staff_number, first_name, last_name, email, department_id, created_by)
VALUES ('INS-001', 'Jean', 'Kouassi', 'jean.kouassi@univ.edu', (SELECT id FROM departments WHERE code = 'CS'), 'seed');
INSERT INTO instructors (staff_number, first_name, last_name, email, department_id, created_by)
VALUES ('INS-002', 'Fatou', 'Diallo', 'fatou.diallo@univ.edu', (SELECT id FROM departments WHERE code = 'CS'), 'seed');
INSERT INTO instructors (staff_number, first_name, last_name, email, department_id, created_by)
VALUES ('INS-003', 'Paul', 'Aka', 'paul.aka@univ.edu', (SELECT id FROM departments WHERE code = 'MATH'), 'seed');

INSERT INTO courses (code, title, credits, instructor_id, created_by)
VALUES ('CS301', 'Database Systems', 4, (SELECT id FROM instructors WHERE staff_number = 'INS-001'), 'seed');
INSERT INTO courses (code, title, credits, instructor_id, created_by)
VALUES ('CS302', 'Operating Systems', 4, (SELECT id FROM instructors WHERE staff_number = 'INS-002'), 'seed');
INSERT INTO courses (code, title, credits, instructor_id, created_by)
VALUES ('MATH201', 'Linear Algebra', 3, (SELECT id FROM instructors WHERE staff_number = 'INS-003'), 'seed');

INSERT INTO enrollments (student_id, course_id, grade, current_status, created_by)
SELECT s.id, c.id, 15.5, 'COMPLETED', 'seed' FROM students s, courses c
WHERE s.registration_number = 'STU-2026-0001' AND c.code = 'CS301';
INSERT INTO enrollments (student_id, course_id, grade, current_status, created_by)
SELECT s.id, c.id, 12, 'COMPLETED', 'seed' FROM students s, courses c
WHERE s.registration_number = 'STU-2026-0002' AND c.code = 'CS301';
INSERT INTO enrollments (student_id, course_id, grade, current_status, created_by)
SELECT s.id, c.id, NULL, 'ENROLLED', 'seed' FROM students s, courses c
WHERE s.registration_number = 'STU-2026-0002' AND c.code = 'CS302';
INSERT INTO enrollments (student_id, course_id, grade, current_status, created_by)
SELECT s.id, c.id, NULL, 'ENROLLED', 'seed' FROM students s, courses c
WHERE s.registration_number = 'STU-2026-0003' AND c.code = 'MATH201';
INSERT INTO enrollments (student_id, course_id, grade, current_status, created_by)
SELECT s.id, c.id, 9.75, 'COMPLETED', 'seed' FROM students s, courses c
WHERE s.registration_number = 'STU-2026-0001' AND c.code = 'MATH201';

COMMIT;
