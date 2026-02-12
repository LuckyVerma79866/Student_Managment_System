-- Professional Student Management System Queries
-- This file contains various SQL queries for managing and reporting on the student management system

-- ===========================================
-- BASIC CRUD OPERATIONS
-- ===========================================

-- 1. Add a new student
INSERT INTO Students (first_name, last_name, email, phone, address, date_of_birth, enrollment_date, dept_id)
VALUES ('New', 'Student', 'new.student@student.edu', '555-1012', 'New Address', '2002-01-01', CURDATE(), 1);

-- 2. Update student information
UPDATE Students
SET phone = '555-9999', address = 'Updated Address'
WHERE student_id = 1;

-- 3. Delete a student (Note: This will cascade delete enrollments due to foreign key constraints)
DELETE FROM Students WHERE student_id = 1;

-- 4. Add a new course
INSERT INTO Courses (course_code, course_name, description, credits, dept_id, instructor_id, semester, year)
VALUES ('CS401', 'Advanced Programming', 'Advanced programming concepts', 3, 1, 1, 'Fall', 2024);

-- 5. Update course information
UPDATE Courses
SET description = 'Updated description'
WHERE course_id = 1;

-- 6. Delete a course
DELETE FROM Courses WHERE course_id = 1;

-- ===========================================
-- STUDENT MANAGEMENT QUERIES
-- ===========================================

-- 7. Get all students with their department information
SELECT s.student_id, s.first_name, s.last_name, s.email, s.gpa, d.dept_name
FROM Students s
JOIN Departments d ON s.dept_id = d.dept_id
ORDER BY s.last_name, s.first_name;

-- 8. Find students by department
SELECT s.first_name, s.last_name, s.email, s.gpa
FROM Students s
JOIN Departments d ON s.dept_id = d.dept_id
WHERE d.dept_name = 'Computer Science'
ORDER BY s.gpa DESC;

-- 9. Get student enrollment history
SELECT s.first_name, s.last_name, c.course_code, c.course_name, e.enrollment_date, e.grade, e.status
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE s.student_id = 11  -- Replace with actual student ID
ORDER BY e.enrollment_date DESC;

-- 10. Find students with GPA above a certain threshold
SELECT first_name, last_name, email, gpa, dept_id
FROM Students
WHERE gpa >= 3.5
ORDER BY gpa DESC;

-- ===========================================
-- COURSE MANAGEMENT QUERIES
-- ===========================================

-- 11. Get all courses with instructor information
SELECT c.course_code, c.course_name, c.credits, c.semester, c.year,
       i.first_name AS instructor_first, i.last_name AS instructor_last, d.dept_name
FROM Courses c
JOIN Instructors i ON c.instructor_id = i.instructor_id
JOIN Departments d ON c.dept_id = d.dept_id
ORDER BY c.year DESC, c.semester DESC, c.course_code;

-- 12. Find courses by department
SELECT course_code, course_name, credits, semester, year
FROM Courses c
JOIN Departments d ON c.dept_id = d.dept_id
WHERE d.dept_name = 'Computer Science'
ORDER BY year DESC, semester DESC;

-- 13. Get course enrollment count
SELECT c.course_code, c.course_name, COUNT(e.student_id) AS enrolled_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY enrolled_students DESC;

-- ===========================================
-- ENROLLMENT MANAGEMENT QUERIES
-- ===========================================

-- 14. Enroll a student in a course
INSERT INTO Enrollments (student_id, course_id, enrollment_date, status)
VALUES (11, 2, CURDATE(), 'Enrolled');  -- Replace with actual IDs

-- 15. Update enrollment grade
UPDATE Enrollments
SET grade = 'A', status = 'Completed'
WHERE student_id = 11 AND course_id = 1;

-- 16. Drop a student from a course
UPDATE Enrollments
SET status = 'Dropped'
WHERE student_id = 11 AND course_id = 2;

-- 17. Get current enrollments for a student
SELECT c.course_code, c.course_name, e.enrollment_date, e.status
FROM Enrollments e
JOIN Courses c ON e.course_id = c.course_id
WHERE e.student_id = 11 AND e.status IN ('Enrolled', 'Dropped');

-- ===========================================
-- REPORTING QUERIES
-- ===========================================

-- 18. Department statistics
SELECT d.dept_name,
       COUNT(DISTINCT s.student_id) AS total_students,
       COUNT(DISTINCT c.course_id) AS total_courses,
       COUNT(DISTINCT i.instructor_id) AS total_instructors
FROM Departments d
LEFT JOIN Students s ON d.dept_id = s.dept_id
LEFT JOIN Courses c ON d.dept_id = c.dept_id
LEFT JOIN Instructors i ON d.dept_id = i.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY total_students DESC;

-- 19. Instructor course load
SELECT i.first_name, i.last_name, COUNT(c.course_id) AS courses_taught, SUM(c.credits) AS total_credits
FROM Instructors i
LEFT JOIN Courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.first_name, i.last_name
ORDER BY courses_taught DESC;

-- 20. Course completion rates
SELECT c.course_code, c.course_name,
       COUNT(CASE WHEN e.status = 'Completed' THEN 1 END) AS completed,
       COUNT(e.enrollment_id) AS total_enrolled,
       ROUND((COUNT(CASE WHEN e.status = 'Completed' THEN 1 END) / COUNT(e.enrollment_id)) * 100, 2) AS completion_rate
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name
HAVING total_enrolled > 0
ORDER BY completion_rate DESC;

-- 21. Student performance analysis
SELECT s.first_name, s.last_name,
       COUNT(e.enrollment_id) AS courses_taken,
       COUNT(CASE WHEN e.status = 'Completed' THEN 1 END) AS courses_completed,
       ROUND(AVG(CASE
           WHEN e.grade = 'A' THEN 4.0
           WHEN e.grade = 'A-' THEN 3.7
           WHEN e.grade = 'B+' THEN 3.3
           WHEN e.grade = 'B' THEN 3.0
           WHEN e.grade = 'B-' THEN 2.7
           WHEN e.grade = 'C+' THEN 2.3
           WHEN e.grade = 'C' THEN 2.0
           WHEN e.grade = 'C-' THEN 1.7
           WHEN e.grade = 'D+' THEN 1.3
           WHEN e.grade = 'D' THEN 1.0
           WHEN e.grade = 'F' THEN 0.0
       END), 2) AS calculated_gpa
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY calculated_gpa DESC;

-- 22. Top performing students
SELECT s.first_name, s.last_name, s.gpa, d.dept_name
FROM Students s
JOIN Departments d ON s.dept_id = d.dept_id
ORDER BY s.gpa DESC
LIMIT 10;

-- 23. Courses with highest enrollment
SELECT c.course_code, c.course_name, COUNT(e.student_id) AS enrollment_count
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY enrollment_count DESC
LIMIT 10;

-- 24. Student age distribution
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 20 THEN 'Under 20'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 20 AND 22 THEN '20-22'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 23 AND 25 THEN '23-25'
        ELSE 'Over 25'
    END AS age_group,
    COUNT(*) AS student_count
FROM Students
GROUP BY age_group
ORDER BY age_group;

-- 25. Semester-wise enrollment trends
SELECT c.semester, c.year, COUNT(e.enrollment_id) AS total_enrollments
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.semester, c.year
ORDER BY c.year DESC, c.semester DESC;

-- ===========================================
-- ADVANCED QUERIES
-- ===========================================

-- 26. Students who haven't completed any courses
SELECT s.first_name, s.last_name, s.email
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id AND e.status = 'Completed'
WHERE e.enrollment_id IS NULL;

-- 27. Courses with no enrollments
SELECT c.course_code, c.course_name, c.semester, c.year
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- 28. Students enrolled in multiple departments' courses
SELECT s.first_name, s.last_name, COUNT(DISTINCT c.dept_id) AS departments_enrolled
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING departments_enrolled > 1
ORDER BY departments_enrolled DESC;

-- 29. Instructor teaching load by semester
SELECT i.first_name, i.last_name, c.semester, c.year, COUNT(c.course_id) AS courses_taught
FROM Instructors i
JOIN Courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.first_name, i.last_name, c.semester, c.year
ORDER BY c.year DESC, c.semester DESC, courses_taught DESC;

-- 30. Student retention rate (simplified - students with enrollments in consecutive years)
SELECT s.student_id, s.first_name, s.last_name,
       MIN(YEAR(c.year)) AS first_year,
       MAX(YEAR(c.year)) AS last_year,
       COUNT(DISTINCT YEAR(c.year)) AS years_active
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING years_active > 1
ORDER BY years_active DESC;
