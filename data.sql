-- Sample Data for Student Management System
-- This script inserts sample data into the tables created by schema.sql

-- Insert Departments
INSERT INTO Departments (dept_name, dept_head) VALUES
('Computer Science', 'Dr. Alice Johnson'),
('Mathematics', 'Dr. Bob Smith'),
('Physics', 'Dr. Carol Williams'),
('Chemistry', 'Dr. David Brown'),
('Biology', 'Dr. Eva Davis');

-- Insert Instructors
INSERT INTO Instructors (first_name, last_name, email, phone, hire_date, dept_id) VALUES
('Alice', 'Johnson', 'alice.johnson@university.edu', '555-0101', '2015-08-15', 1),
('Bob', 'Smith', 'bob.smith@university.edu', '555-0102', '2010-01-10', 2),
('Carol', 'Williams', 'carol.williams@university.edu', '555-0103', '2012-05-20', 3),
('David', 'Brown', 'david.brown@university.edu', '555-0104', '2018-09-01', 4),
('Eva', 'Davis', 'eva.davis@university.edu', '555-0105', '2016-03-12', 5),
('Frank', 'Miller', 'frank.miller@university.edu', '555-0106', '2019-11-05', 1),
('Grace', 'Wilson', 'grace.wilson@university.edu', '555-0107', '2014-07-22', 2);

-- Insert Courses
INSERT INTO Courses (course_code, course_name, description, credits, dept_id, instructor_id, semester, year) VALUES
('CS101', 'Introduction to Computer Science', 'Basic concepts of programming and algorithms', 3, 1, 1, 'Fall', 2023),
('CS201', 'Data Structures', 'Advanced data structures and algorithms', 4, 1, 6, 'Spring', 2024),
('MATH101', 'Calculus I', 'Limits, derivatives, and integrals', 4, 2, 2, 'Fall', 2023),
('MATH201', 'Linear Algebra', 'Vector spaces and linear transformations', 3, 2, 7, 'Spring', 2024),
('PHYS101', 'Physics I', 'Mechanics and thermodynamics', 4, 3, 3, 'Fall', 2023),
('CHEM101', 'General Chemistry', 'Atomic structure and chemical reactions', 4, 4, 4, 'Fall', 2023),
('BIO101', 'Biology I', 'Cell structure and genetics', 4, 5, 5, 'Spring', 2024),
('CS301', 'Database Systems', 'Relational databases and SQL', 3, 1, 1, 'Fall', 2023),
('MATH301', 'Statistics', 'Probability and statistical inference', 3, 2, 2, 'Spring', 2024);

-- Insert Students
INSERT INTO Students (first_name, last_name, email, phone, address, date_of_birth, enrollment_date, gpa, dept_id) VALUES
('John', 'Doe', 'john.doe@student.edu', '555-1001', '123 Main St, City, State 12345', '2000-05-15', '2018-08-25', 3.5, 1),
('Jane', 'Smith', 'jane.smith@student.edu', '555-1002', '456 Oak Ave, City, State 12345', '1999-11-22', '2017-08-25', 3.8, 2),
('Mike', 'Johnson', 'mike.johnson@student.edu', '555-1003', '789 Pine Rd, City, State 12345', '2001-03-10', '2019-08-25', 3.2, 3),
('Sarah', 'Williams', 'sarah.williams@student.edu', '555-1004', '321 Elm St, City, State 12345', '2000-07-08', '2018-08-25', 3.9, 4),
('Tom', 'Brown', 'tom.brown@student.edu', '555-1005', '654 Maple Dr, City, State 12345', '1999-09-30', '2017-08-25', 3.1, 5),
('Emily', 'Davis', 'emily.davis@student.edu', '555-1006', '987 Cedar Ln, City, State 12345', '2001-01-14', '2019-08-25', 3.7, 1),
('Chris', 'Miller', 'chris.miller@student.edu', '555-1007', '147 Birch St, City, State 12345', '2000-12-05', '2018-08-25', 3.4, 2),
('Lisa', 'Wilson', 'lisa.wilson@student.edu', '555-1008', '258 Spruce Ave, City, State 12345', '1999-04-18', '2017-08-25', 3.6, 3),
('David', 'Moore', 'david.moore@student.edu', '555-1009', '369 Willow Rd, City, State 12345', '2001-06-27', '2019-08-25', 3.0, 4),
('Anna', 'Taylor', 'anna.taylor@student.edu', '555-1010', '741 Poplar St, City, State 12345', '2000-08-12', '2018-08-25', 3.8, 5),
('Lucky', 'Verma', 'lucky.verma@student.edu', '555-1011', '852 Ash St, City, State 12345', '2000-10-15', '2019-08-25', 3.5, 1);

-- Insert Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date, grade, status) VALUES
(1, 1, '2023-08-25', 'A', 'Completed'),
(1, 2, '2024-01-15', NULL, 'Enrolled'),
(1, 8, '2023-08-25', 'B+', 'Completed'),
(2, 3, '2023-08-25', 'A-', 'Completed'),
(2, 4, '2024-01-15', NULL, 'Enrolled'),
(2, 9, '2024-01-15', NULL, 'Enrolled'),
(3, 5, '2023-08-25', 'B', 'Completed'),
(4, 6, '2023-08-25', 'A', 'Completed'),
(5, 7, '2024-01-15', NULL, 'Enrolled'),
(6, 1, '2023-08-25', 'B+', 'Completed'),
(6, 2, '2024-01-15', NULL, 'Enrolled'),
(7, 3, '2023-08-25', 'A-', 'Completed'),
(7, 4, '2024-01-15', NULL, 'Enrolled'),
(8, 5, '2023-08-25', 'B-', 'Completed'),
(9, 6, '2023-08-25', 'C+', 'Completed'),
(10, 7, '2024-01-15', NULL, 'Enrolled'),
(10, 1, '2023-08-25', 'A', 'Completed'),
(11, 1, '2023-08-25', 'A-', 'Completed'),
(11, 8, '2023-08-25', NULL, 'Enrolled');
