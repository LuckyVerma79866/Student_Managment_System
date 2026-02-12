-- Professional Student Management System Views
-- This file contains useful views for the student management system

-- View: Student Details with Department
CREATE VIEW student_details AS
SELECT s.student_id, s.first_name, s.last_name, s.email, s.phone, s.address,
       s.date_of_birth, s.enrollment_date, s.graduation_date, s.gpa,
       d.dept_name, d.dept_head
FROM Students s
LEFT JOIN Departments d ON s.dept_id = d.dept_id;

-- View: Course Details with Instructor and Department
CREATE VIEW course_details AS
SELECT c.course_id, c.course_code, c.course_name, c.description, c.credits,
       c.semester, c.year, d.dept_name,
       i.first_name AS instructor_first, i.last_name AS instructor_last, i.email AS instructor_email
FROM Courses c
LEFT JOIN Departments d ON c.dept_id = d.dept_id
LEFT JOIN Instructors i ON c.instructor_id = i.instructor_id;

-- View: Enrollment Details
CREATE VIEW enrollment_details AS
SELECT e.enrollment_id, e.enrollment_date, e.grade, e.status,
       s.student_id, s.first_name AS student_first, s.last_name AS student_last, s.email AS student_email,
       c.course_id, c.course_code, c.course_name, c.credits
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- View: Student GPA Summary
CREATE VIEW student_gpa_summary AS
SELECT s.student_id, s.first_name, s.last_name,
       COUNT(e.enrollment_id) AS total_courses,
       COUNT(CASE WHEN e.status = 'Completed' THEN 1 END) AS completed_courses,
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
           ELSE NULL
       END), 2) AS calculated_gpa
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name;

-- View: Course Enrollment Statistics
CREATE VIEW course_enrollment_stats AS
SELECT c.course_id, c.course_code, c.course_name, c.credits, c.semester, c.year,
       COUNT(e.student_id) AS enrolled_students,
       COUNT(CASE WHEN e.status = 'Completed' THEN 1 END) AS completed_students,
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
           ELSE NULL
       END), 2) AS average_grade
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name, c.credits, c.semester, c.year;

-- View: Instructor Course Load
CREATE VIEW instructor_course_load AS
SELECT i.instructor_id, i.first_name, i.last_name, i.email, i.hire_date,
       d.dept_name, COUNT(c.course_id) AS current_courses,
       SUM(c.credits) AS total_credits_taught
FROM Instructors i
LEFT JOIN Departments d ON i.dept_id = d.dept_id
LEFT JOIN Courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.first_name, i.last_name, i.email, i.hire_date, d.dept_name;

-- View: Department Statistics
CREATE VIEW department_stats AS
SELECT d.dept_id, d.dept_name, d.dept_head,
       COUNT(DISTINCT s.student_id) AS total_students,
       COUNT(DISTINCT i.instructor_id) AS total_instructors,
       COUNT(DISTINCT c.course_id) AS total_courses,
       COUNT(DISTINCT e.enrollment_id) AS total_enrollments
FROM Departments d
LEFT JOIN Students s ON d.dept_id = s.dept_id
LEFT JOIN Instructors i ON d.dept_id = i.dept_id
LEFT JOIN Courses c ON d.dept_id = c.dept_id
LEFT JOIN Enrollments e ON (s.student_id = e.student_id OR c.course_id = e.course_id)
GROUP BY d.dept_id, d.dept_name, d.dept_head;

-- View: Student Transcript
CREATE VIEW student_transcript AS
SELECT s.student_id, s.first_name, s.last_name,
       c.course_code, c.course_name, c.credits, c.semester, c.year,
       e.grade, e.enrollment_date, e.status,
       i.first_name AS instructor_first, i.last_name AS instructor_last
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
LEFT JOIN Instructors i ON c.instructor_id = i.instructor_id
ORDER BY s.student_id, e.enrollment_date DESC;

-- View: Current Enrollments
CREATE VIEW current_enrollments AS
SELECT s.student_id, s.first_name, s.last_name, s.email,
       c.course_id, c.course_code, c.course_name, c.credits, c.semester, c.year,
       e.enrollment_date, e.status
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.status IN ('Enrolled', 'Dropped');

-- View: Completed Courses
CREATE VIEW completed_courses AS
SELECT s.student_id, s.first_name, s.last_name,
       c.course_id, c.course_code, c.course_name, c.credits,
       e.grade, e.enrollment_date
FROM Enrollments e
JOIN Students s ON e.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.status = 'Completed';
