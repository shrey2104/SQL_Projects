-- SQL Final Project
-- University Course Management System
-- Created by: Aanal Patel

-- Creating a database to manage university information

CREATE DATABASE University_Management;

-- Selecting the database for further operations

USE University_Management;

-- Checking the available databases

SHOW DATABASES;

-- Creating a table to store department details

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

-- Creating a table to store student information

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

-- Creating a table to store available courses

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

-- Creating a table to store instructor details

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

-- Creating a table to manage student course enrollments

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);

-- Checking whether all tables are created successfully

SHOW TABLES;

-- Adding department details

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Management'),
(4, 'Finance'),
(5, 'Commerce');

SELECT * FROM Departments;

-- Adding student information

INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Aarav', 'Patel', 'aarav@email.com', '2002-03-12', '2023-08-01'),
(4, 'Priya', 'Shah', 'priya@email.com', '2003-06-15', '2024-08-01'),
(5, 'Rahul', 'Mehta', 'rahul@email.com', '2001-04-20', '2022-08-01'),
(6, 'Neha', 'Desai', 'neha@email.com', '2002-07-10', '2023-08-01'),
(7, 'Rohan', 'Joshi', 'rohan@email.com', '2003-09-18', '2024-08-01'),
(8, 'Diya', 'Patel', 'diya@email.com', '2004-02-14', '2025-08-01'),
(9, 'Karan', 'Shah', 'karan@email.com', '2001-11-22', '2022-08-01'),
(10, 'Riya', 'Mehta', 'riya@email.com', '2002-12-05', '2023-08-01'),
(11, 'Jay', 'Desai', 'jay@email.com', '2003-05-17', '2024-08-01'),
(12, 'Isha', 'Joshi', 'isha@email.com', '2004-08-25', '2025-08-01'),
(13, 'Dev', 'Patel', 'dev@email.com', '2003-10-15', '2024-08-01');

SELECT * FROM Students;

-- Adding available university courses

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Business Management', 3, 3),
(104, 'Financial Accounting', 4, 4),
(105, 'Business Statistics', 2, 3),
(106, 'Python Programming', 1, 4),
(107, 'Economics', 5, 3),
(108, 'Applied Mathematics', 2, 4);

SELECT * FROM Courses;

-- Adding instructor details and salaries

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 65000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 55000),
(3, 'Amit', 'Patel', 'amit@univ.com', 1, 75000),
(4, 'Sneha', 'Shah', 'sneha@univ.com', 3, 60000),
(5, 'Raj', 'Mehta', 'raj@univ.com', 4, 70000),
(6, 'Nisha', 'Desai', 'nisha@univ.com', 5, 50000);

SELECT * FROM Instructors;

-- Adding student course enrollment details

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 2, 101, '2021-08-01'),
(4, 3, 101, '2023-08-01'),
(5, 4, 101, '2024-08-01'),
(6, 5, 101, '2022-08-01'),
(7, 6, 101, '2023-08-01'),
(8, 7, 101, '2024-08-01'),
(9, 8, 101, '2025-08-01'),
(10, 9, 101, '2022-08-01'),
(11, 10, 101, '2023-08-01'),
(12, 11, 101, '2024-08-01'),
(13, 12, 101, '2025-08-01'),
(14, 1, 102, '2022-08-01'),
(15, 3, 102, '2023-08-01'),
(16, 4, 102, '2024-08-01'),
(17, 5, 102, '2022-08-01'),
(18, 6, 102, '2023-08-01'),
(19, 7, 103, '2024-08-01'),
(20, 8, 104, '2025-08-01');

SELECT * FROM Enrollments;

-- Query 1: CRUD Operations

-- Adding a new department
INSERT INTO Departments
VALUES (6, 'Marketing');

-- Displaying department details
SELECT * FROM Departments;

-- Updating the department name
UPDATE Departments
SET DepartmentName = 'Digital Marketing'
WHERE DepartmentID = 6;

-- Deleting the temporary department
DELETE FROM Departments
WHERE DepartmentID = 6;

-- Adding a new student
INSERT INTO Students VALUES
(14, 'Anjali', 'Shah', 'anjali@email.com',
'2003-05-15', '2025-08-01');

-- Displaying student details
SELECT * FROM Students;

-- Updating the student's email
UPDATE Students
SET Email = 'anjali.shah@email.com'
WHERE StudentID = 14;

-- Deleting the temporary student
DELETE FROM Students
WHERE StudentID = 14;

-- Adding a new course
INSERT INTO Courses
VALUES (109, 'Data Analytics', 1, 3);

-- Displaying course details
SELECT * FROM Courses;

-- Updating course credits
UPDATE Courses
SET Credits = 4
WHERE CourseID = 109;

-- Deleting the temporary course
DELETE FROM Courses
WHERE CourseID = 109;

-- Adding a new instructor
INSERT INTO Instructors VALUES
(7, 'Kavita', 'Patel', 'kavita@univ.com',
1, 60000);

-- Displaying instructor details
SELECT * FROM Instructors;

-- Updating the instructor's salary
UPDATE Instructors
SET Salary = 65000
WHERE InstructorID = 7;

-- Deleting the temporary instructor
DELETE FROM Instructors
WHERE InstructorID = 7;

-- Adding a new enrollment
INSERT INTO Enrollments
VALUES (21, 13, 105, '2024-08-01');

-- Displaying enrollment details
SELECT * FROM Enrollments;

-- Updating the enrolled course
UPDATE Enrollments
SET CourseID = 106
WHERE EnrollmentID = 21;

-- Deleting the temporary enrollment
DELETE FROM Enrollments
WHERE EnrollmentID = 21;

-- Checking records after CRUD operations

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;

-- Query 2: Find students who enrolled after 2022

SELECT * FROM Students
WHERE EnrollmentDate >= '2023-01-01';

-- Query 3: Display up to 5 Mathematics courses

SELECT * FROM Courses
WHERE DepartmentID = 2
LIMIT 5;

-- Query 4: Find courses with more than 5 students

SELECT CourseID, COUNT(DISTINCT StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(DISTINCT StudentID) > 5;

-- Query 5: Find students enrolled in both courses

SELECT StudentID, FirstName, LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID = 101
)
AND StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID = 102
);

-- Query 6: Find students enrolled in either course

SELECT StudentID, FirstName, LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID = 101 OR CourseID = 102
);

-- Query 7: Calculate average credits for all courses

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- Query 8: Find the highest salary in Computer Science

SELECT MAX(Salary) AS MaximumSalary
FROM Instructors
WHERE DepartmentID = 1;

-- Query 9: Count students in each department

SELECT d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c
ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- Query 10: Display students with their enrolled courses

SELECT s.StudentID, s.FirstName, s.LastName,
       c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

-- Query 11: Display all students and their courses, if any

SELECT s.StudentID, s.FirstName, s.LastName,
       c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;

-- Query 12: Find students enrolled in popular courses

SELECT StudentID, FirstName, LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 10
    )
);

-- Query 13: Extract the enrollment year of students

SELECT StudentID, FirstName, LastName,
       EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- Query 14: Display the full name of instructors

SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- Query 15: Calculate the running total of students enrolled in courses

SELECT c.CourseID, c.CourseName,
       COUNT(DISTINCT e.StudentID) AS TotalStudents,
       SUM(COUNT(DISTINCT e.StudentID)) OVER (
           ORDER BY c.CourseID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotal
FROM Courses c
LEFT JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY c.CourseID;

-- Query 16: Categorize students as Senior or Junior

SELECT StudentID, FirstName, LastName,
       EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
           THEN 'Senior'
           ELSE 'Junior'
       END AS StudentStatus
FROM Students;