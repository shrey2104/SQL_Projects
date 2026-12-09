-- Project: Student Performance & Attendance Tracker

-- Create a database to manage student records
CREATE DATABASE student_tracker;

-- Select the database
USE student_tracker;

-- Check available databases
SHOW DATABASES;

-- Create a table to store department details

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

-- Check the table structure
DESC departments;

-- Create a table to store student information

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address VARCHAR(255),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- Check the student table structure
DESC students;

-- Create a table to store faculty information

CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    experience_years INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- Check the faculty table structure
DESC faculty;

-- Create a table to store course details

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT,
    FOREIGN KEY (faculty_id)
        REFERENCES faculty(faculty_id)
);

-- Check the course table structure
DESC courses;

-- Create a table to store student course enrollments

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id),
    UNIQUE (student_id, course_id)
);

-- Check the enrollment table structure
DESC enrollments;

-- Create a table to store daily attendance records

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late'),
    FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

-- Check the attendance table structure
DESC attendance;

-- Create a table to store student marks and grades

CREATE TABLE grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    marks_obtained INT,
    grade VARCHAR(5),
    FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id),
    CHECK (marks_obtained BETWEEN 0 AND 100)
);

-- Check the grades table structure
DESC grades;

-- Insert department details

INSERT INTO departments (department_name)
VALUES
('Computer Science'),
('Finance'),
('Management'),
('Commerce'),
('Information Technology');

-- Display all department records

SELECT * FROM departments;

-- Insert student details into the students table

INSERT INTO students
(name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
('Aarav Patel', '2003-05-12', 'Male', 'aarav@example.com', '9000000001', 'Ahmedabad', '2024-06-15', 1),

('Diya Shah', '2004-08-20', 'Female', 'diya@example.com', '9000000002', 'Surat', '2024-06-15', 2),

('Rohan Mehta', '2003-02-10', 'Male', 'rohan@example.com', '9000000003', 'Vadodara', '2024-07-10', 1),

('Priya Joshi', '2004-11-15', 'Female', 'priya@example.com', '9000000004', 'Rajkot', '2024-07-10', 3),

('Meet Desai', '2003-07-25', 'Male', 'meet@example.com', '9000000005', 'Ahmedabad', '2024-08-05', 4),

('Riya Trivedi', '2004-03-18', 'Female', 'riya@example.com', '9000000006', 'Gandhinagar', '2024-08-05', 5),

('Dhruv Parmar', '2003-09-14', 'Male', NULL, '9000000007', 'Surat', '2024-06-20', 1),

('  Neha Sharma  ', '2004-01-22', 'Female', 'neha@example.com', '9000000008', 'Ahmedabad', '2024-07-15', 2),

('Yash Pandya', '2003-12-08', 'Male', 'yash@example.com', '9000000009', 'Rajkot', '2024-08-10', 3),

('Krisha Dave', '2004-06-30', 'Female', 'krisha@example.com', '9000000010', 'Vadodara', '2024-06-25', 4),

('Dev Patel', '2003-04-17', 'Male', 'dev@example.com', '9000000011', 'Ahmedabad', '2024-07-20', 5),

('Mahi Shah', '2004-10-12', 'Female', NULL, '9000000012', 'Gandhinagar', '2024-08-15', 1);

-- Display all student records

SELECT * FROM students;

-- Count the total number of students

SELECT COUNT(*) AS total_students
FROM students;

-- Insert faculty details

INSERT INTO faculty
(name, email, phone_number, department_id, experience_years)
VALUES
('Rajesh Patel', 'rajesh@example.com', '9100000001', 1, 8),
('Sneha Shah', 'sneha@example.com', '9100000002', 2, 6),
('Amit Mehta', 'amit@example.com', '9100000003', 3, 4),
('Pooja Joshi', 'pooja@example.com', '9100000004', 4, 10),
('Nirav Desai', 'nirav@example.com', '9100000005', 5, 3),
('Kavita Sharma', 'kavita@example.com', '9100000006', 1, 7),
('Vishal Dave', 'vishal@example.com', '9100000007', 2, 5);

-- Display all faculty records

SELECT * FROM faculty;

-- Insert student enrollment details

INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2024-06-20'),
(1, 6, '2024-06-22'),
(2, 2, '2024-06-20'),
(2, 7, '2024-06-25'),
(3, 1, '2024-07-15'),
(3, 5, '2024-07-16'),
(4, 3, '2024-07-15'),
(5, 4, '2024-08-10'),
(6, 5, '2024-08-10'),
(6, 6, '2024-08-12'),
(7, 1, '2024-06-25'),
(8, 2, '2024-07-20'),
(8, 7, '2024-07-22'),
(9, 3, '2024-08-15'),
(10, 4, '2024-06-30'),
(11, 5, '2024-07-25'),
(12, 1, '2024-08-20'),
(12, 6, '2024-08-22');

-- Display all enrollment records

SELECT * FROM enrollments;

-- Count the total attendance records

SELECT COUNT(*) AS total_attendance
FROM attendance;

-- Insert student marks and grades

INSERT INTO grades
(student_id, course_id, marks_obtained, grade)
VALUES
(1, 1, 92, 'A'),
(1, 6, 88, 'A'),
(2, 2, 85, 'A'),
(2, 7, 78, 'B'),
(3, 1, 65, 'C'),
(3, 5, 72, 'B'),
(4, 3, 95, 'A'),
(5, 4, 58, 'C'),
(6, 5, 82, 'A'),
(6, 6, 75, 'B'),
(7, 1, 35, 'F'),
(8, 2, 90, 'A'),
(8, 7, 85, 'A'),
(9, 3, 68, 'C'),
(10, 4, 55, 'C'),
(11, 5, 92, 'A'),
(12, 1, 38, 'F'),
(12, 6, 62, 'C');

-- Display all grade records

SELECT * FROM grades;

-- Count the total grade records

SELECT COUNT(*) AS total_grades
FROM grades;

-- Add a new student
INSERT INTO students
(name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
('Anjali Patel', '2004-05-15', 'Female',
'anjali@example.com', '9000000013',
'Ahmedabad', '2024-08-20', 1);

-- Add a new faculty member
INSERT INTO faculty
(name, email, phone_number, department_id, experience_years)
VALUES
('Manish Shah', 'manish@example.com',
'9100000008', 1, 6);

-- Add a new course
INSERT INTO courses (course_name, faculty_id)
VALUES ('Web Development', 8);

-- Enroll the new student in a course
INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES (13, 9, '2024-08-25');

-- Display all student details

SELECT * FROM students;

-- Update the contact details of a student

UPDATE students
SET phone_number = '9000000099',
    email = 'aarav.patel@example.com'
WHERE student_id = 1;

-- Check the updated record

SELECT * FROM students
WHERE student_id = 1;

-- Remove the student's enrollment first

DELETE FROM enrollments
WHERE student_id = 13;

-- Delete the dropped-out student

DELETE FROM students
WHERE student_id = 13;

-- Check the remaining students

SELECT * FROM students;

-- Find students from the Computer Science department

SELECT s.student_id, s.name, d.department_name
FROM students s
JOIN departments d
ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

-- Display the top 10 students based on average marks

SELECT s.student_id, s.name,
       ROUND(AVG(g.marks_obtained), 2) AS average_marks
FROM students s
JOIN grades g
ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
ORDER BY average_marks DESC
LIMIT 10;

-- Find students with low attendance

SELECT s.student_id, s.name,
       ROUND(
           SUM(CASE
               WHEN a.status IN ('Present', 'Late') THEN 1
               ELSE 0
           END) * 100.0 / COUNT(*), 2
       ) AS attendance_percentage
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;

-- Find students with low attendance and failing marks

SELECT s.student_id, s.name,
       ROUND(AVG(a.status IN ('Present', 'Late')) * 100, 2)
       AS attendance_percentage
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
WHERE s.student_id IN (
    SELECT student_id
    FROM grades
    WHERE marks_obtained < 40
)
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 50
AND attendance_percentage IS NOT NULL;

-- Find students with high marks or perfect attendance

SELECT student_id, name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM grades
    WHERE marks_obtained > 90
)
OR student_id IN (
    SELECT student_id
    FROM attendance
    GROUP BY student_id
    HAVING AVG(status IN ('Present', 'Late')) = 1
);

-- Add a faculty member without a course

INSERT INTO faculty
(name, email, phone_number, department_id, experience_years)
VALUES
('Hetal Patel', 'hetal@example.com', '9100000009', 3, 4);

-- Find faculty members without assigned courses

SELECT faculty_id, name
FROM faculty
WHERE faculty_id NOT IN (
    SELECT faculty_id
    FROM courses
    WHERE faculty_id IS NOT NULL
);

-- Display student names in alphabetical order

SELECT student_id, name
FROM students
ORDER BY TRIM(name) ASC;

-- Count enrolled students in each department

SELECT d.department_name,
       COUNT(DISTINCT e.student_id) AS total_students
FROM departments d
LEFT JOIN students s
ON d.department_id = s.department_id
LEFT JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY d.department_id, d.department_name;

-- Calculate average marks for each course

SELECT c.course_name,
       ROUND(AVG(g.marks_obtained), 2) AS average_marks
FROM courses c
JOIN grades g
ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

-- Calculate the average attendance percentage

SELECT ROUND(AVG(attendance_percentage), 2)
       AS average_attendance
FROM (
    SELECT student_id,
           SUM(CASE
               WHEN status IN ('Present', 'Late') THEN 1
               ELSE 0
           END) * 100.0 / COUNT(*) AS attendance_percentage
    FROM attendance
    GROUP BY student_id
) AS student_attendance;

-- Find the highest and lowest marks for each course

SELECT c.course_name,
       MAX(g.marks_obtained) AS highest_marks,
       MIN(g.marks_obtained) AS lowest_marks
FROM courses c
JOIN grades g
ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

-- Count the total students in each department

SELECT d.department_name,
       COUNT(s.student_id) AS total_students
FROM departments d
LEFT JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- Check the primary keys of all tables

SELECT TABLE_NAME, COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'student_tracker'
AND CONSTRAINT_NAME = 'PRIMARY';

-- Check the relationships between tables

SELECT TABLE_NAME, COLUMN_NAME,
       REFERENCED_TABLE_NAME,
       REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'student_tracker'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Check the constraints in the enrollments table

SHOW CREATE TABLE enrollments;

-- Display students and their enrolled courses

SELECT s.name AS student_name, c.course_name
FROM students s
INNER JOIN enrollments e
ON s.student_id = e.student_id
INNER JOIN courses c
ON e.course_id = c.course_id;

-- Display all faculty members and their assigned courses

SELECT f.name AS faculty_name, c.course_name
FROM faculty f
LEFT JOIN courses c
ON f.faculty_id = c.faculty_id;

-- Display all courses and their faculty members

SELECT c.course_name, f.name AS faculty_name
FROM faculty f
RIGHT JOIN courses c
ON f.faculty_id = c.faculty_id;

-- Display all faculty members and courses

SELECT f.name AS faculty_name, c.course_name
FROM faculty f
LEFT JOIN courses c
ON f.faculty_id = c.faculty_id

UNION

SELECT f.name AS faculty_name, c.course_name
FROM faculty f
RIGHT JOIN courses c
ON f.faculty_id = c.faculty_id;

-- Find students who scored above the average marks

SELECT s.name, g.marks_obtained
FROM students s
JOIN grades g
ON s.student_id = g.student_id
WHERE g.marks_obtained > (
    SELECT AVG(marks_obtained)
    FROM grades
);

-- Find courses taught by experienced faculty members

SELECT course_id, course_name
FROM courses
WHERE faculty_id IN (
    SELECT faculty_id
    FROM faculty
    WHERE experience_years >= 5
);

-- Add additional absence records for a student

INSERT INTO attendance
(student_id, course_id, attendance_date, status)
VALUES
(7, 1, '2024-09-03', 'Absent'),
(7, 1, '2024-09-04', 'Absent'),
(7, 1, '2024-09-05', 'Absent'),
(7, 1, '2024-09-06', 'Absent'),
(7, 1, '2024-09-07', 'Absent'),
(7, 1, '2024-09-08', 'Absent'),
(7, 1, '2024-09-09', 'Absent'),
(7, 1, '2024-09-10', 'Absent'),
(7, 1, '2024-09-11', 'Absent'),
(7, 1, '2024-09-12', 'Absent');

-- Find students who missed more than 10 classes

SELECT student_id, name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM attendance
    WHERE status = 'Absent'
    GROUP BY student_id
    HAVING COUNT(*) > 10
);

-- Extract the month to analyze attendance trends

SELECT MONTH(attendance_date) AS month_number,
       MONTHNAME(attendance_date) AS month_name,
       COUNT(*) AS total_records
FROM attendance
GROUP BY MONTH(attendance_date),
         MONTHNAME(attendance_date);
         
         -- Calculate completed years since admission

SELECT student_id, name, admission_date,
       TIMESTAMPDIFF(YEAR, admission_date, CURDATE())
       AS years_since_admission
FROM students;

-- Display attendance dates in the required format

SELECT attendance_id, student_id,
       DATE_FORMAT(attendance_date, '%d-%m-%Y')
       AS formatted_date,
       status
FROM attendance;

-- Display faculty names in uppercase

SELECT faculty_id,
       UPPER(name) AS faculty_name
FROM faculty;

-- Remove extra spaces from student names

SELECT student_id, name AS original_name,
       TRIM(name) AS cleaned_name
FROM students;

-- Display a message when an email is missing

SELECT student_id, name,
       IFNULL(email, 'Email Not Provided') AS email
FROM students;

-- Rank students based on their total marks

SELECT s.student_id, s.name,
       SUM(g.marks_obtained) AS total_marks,
       RANK() OVER (
           ORDER BY SUM(g.marks_obtained) DESC
       ) AS student_rank
FROM students s
JOIN grades g
ON s.student_id = g.student_id
GROUP BY s.student_id, s.name;

-- Calculate cumulative attendance for each course

SELECT course_id, student_id, attendance_date, status,
       ROUND(
           AVG(CASE
               WHEN status IN ('Present', 'Late') THEN 1
               ELSE 0
           END) OVER (
               PARTITION BY course_id
               ORDER BY attendance_date, attendance_id
               ROWS BETWEEN UNBOUNDED PRECEDING
               AND CURRENT ROW
           ) * 100, 2
       ) AS cumulative_attendance
FROM attendance;

-- Calculate monthly enrollments and running total

SELECT DATE_FORMAT(enrollment_date, '%Y-%m') AS month,
       COUNT(*) AS monthly_enrollments,
       SUM(COUNT(*)) OVER (
           ORDER BY DATE_FORMAT(enrollment_date, '%Y-%m')
       ) AS running_total
FROM enrollments
GROUP BY DATE_FORMAT(enrollment_date, '%Y-%m')
ORDER BY month;

-- Categorize students based on their marks

SELECT s.name, c.course_name, g.marks_obtained,
       CASE
           WHEN g.marks_obtained > 90 THEN 'Excellent'
           WHEN g.marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM students s
JOIN grades g
ON s.student_id = g.student_id
JOIN courses c
ON g.course_id = c.course_id;

-- Categorize students based on attendance percentage

SELECT name,
       ROUND(attendance_percentage, 2) AS attendance_percentage,
       CASE
           WHEN attendance_percentage > 80 THEN 'Regular'
           WHEN attendance_percentage BETWEEN 50 AND 80
               THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_category
FROM (
    SELECT s.student_id, s.name,
           AVG(CASE
               WHEN a.status IN ('Present', 'Late') THEN 1
               ELSE 0
           END) * 100 AS attendance_percentage
    FROM students s
    JOIN attendance a
    ON s.student_id = a.student_id
    GROUP BY s.student_id, s.name
) AS student_attendance;

-- Add a student who has not enrolled in any course

INSERT INTO students
(name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
('Karan Shah', '2004-09-15', 'Male',
'karan@example.com', '9000000014',
'Ahmedabad', '2024-08-25', 1);

-- Display student details with department names

SELECT s.*, d.department_name
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id;

-- Find students without course enrollments

SELECT s.student_id, s.name
FROM students s
LEFT JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Find courses without assigned faculty members

SELECT c.course_id, c.course_name
FROM faculty f
RIGHT JOIN courses c
ON f.faculty_id = c.faculty_id
WHERE f.faculty_id IS NULL;

-- Find students who have not received grades

SELECT student_id, name
FROM (
    SELECT s.student_id, s.name, g.grade_id
    FROM students s
    LEFT JOIN grades g
    ON s.student_id = g.student_id

    UNION

    SELECT s.student_id, s.name, g.grade_id
    FROM students s
    RIGHT JOIN grades g
    ON s.student_id = g.student_id
) AS full_join
WHERE grade_id IS NULL;

