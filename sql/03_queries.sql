-- Step 4: queries

-- 1. Students enrolled in the course "Database Systems"
SELECT s.registration_number, s.first_name, s.last_name, s.email, e.current_status, e.grade
FROM students s
JOIN enrollments e ON e.student_id = s.id
JOIN courses c ON c.id = e.course_id
WHERE c.title = 'Database Systems'
  AND e.current_status <> 'DROPPED'
ORDER BY s.last_name, s.first_name;

-- 2. All the courses with the name of their instructor
SELECT c.id, c.code, c.title, c.credits,
       i.first_name || ' ' || i.last_name AS instructor,
       d.label AS department
FROM courses c
LEFT JOIN instructors i ON i.id = c.instructor_id
LEFT JOIN departments d ON d.id = i.department_id
ORDER BY c.code;

-- 3. Students who are not enrolled in any course
SELECT s.registration_number, s.first_name, s.last_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.id
)
ORDER BY s.last_name;

-- 4. Update the email address of a student
UPDATE students
SET email = LOWER(TRIM('Mariam.Traore@Student.Univ.edu')),
    updated_by = 'registrar'
WHERE registration_number = 'STU-2026-0003';

SELECT registration_number, email, updated_by, updated_at
FROM students
WHERE registration_number = 'STU-2026-0003';

-- 5. Delete a course by its id (its enrollments go with it: ON DELETE CASCADE)
DELETE FROM courses
WHERE id = 3;

SELECT id, code, title FROM courses ORDER BY id;

COMMIT;
