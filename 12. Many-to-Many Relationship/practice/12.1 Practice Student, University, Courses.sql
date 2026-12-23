-- Scenario: Students & Courses
-- A university offers multiple courses, and students can enrol in multiple courses.

-- For example:
-- - Ahmed can enrol in Python, Networking and Linux.
-- - Bilal can enrol in Python and Linux.
-- - Hamza can enrol in Networking and Cybersecurity.
-- - A course can have multiple students enrolled in it.

-- Part 1 – Create the tables
-- Your tasks:
-- 1. Create a database named student_courses_db.
-- 2. Create the students table.
-- 3. Create the courses table.
-- 4. Create the enrollments table.
-- 5. Establish the relationships using foreign keys.

CREATE DATABASE student_courses_db;
USE student_courses_db;

CREATE TABLE students(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    age INT
);

CREATE TABLE courses(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    duration_months INT
);

CREATE TABLE enrollments(
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


-- Part 2 – Insert records
-- Students
-- student_id	student_name	age
-- 1	Ahmed	24
-- 2	Bilal	23
-- 3	Hamza	25
-- 4	Omar	22
-- Courses
-- course_id	course_name	duration_months
-- 101	Python	3
-- 102	Networking	4
-- 103	Linux	2
-- 104	Cybersecurity	6
-- Enrollments
-- enrollment_id	student_id	course_id	enrollment_date
-- 1	1	101	2026-01-10
-- 2	1	102	2026-01-12
-- 3	1	103	2026-01-15
-- 4	2	101	2026-01-11
-- 5	2	103	2026-01-16
-- 6	3	102	2026-01-13
-- 7	3	104	2026-01-18
-- 8	4	101	2026-01-14
-- 9	4	104	2026-01-20


INSERT INTO Students (student_id, student_name, age)
VALUES
    (1, 'Ahmed', 24),
    (2, 'Bilal', 23),
    (3, 'Hamza', 25),
    (4, 'Omar', 22);

INSERT INTO Courses (course_id, course_name, duration_months)
VALUES
    (101, 'Python', 3),
    (102, 'Networking', 4),
    (103, 'Linux', 2),
    (104, 'Cybersecurity', 6);

INSERT INTO enrollments(student_id, course_id, enrollment_date)
VALUES (1, 101, '2026-01-10'),
    (1, 102, '2026-01-12'),
    (1, 103, '2026-01-15'),
    (2, 101, '2026-01-11'),
    (2, 103, '2026-01-16'),
    (3, 102, '2026-01-13'),
    (3, 104, '2026-01-18'),
    (4, 101, '2026-01-14'),
    (4, 104, '2026-01-20');

-- Part 3 – JOIN challenges
-- Write SQL queries to solve these problems:
-- #	Challenge
-- 1	Display all students along with the courses they are enrolled in.
-- 2	Display all courses taken by Ahmed.
-- 3	Display all students enrolled in Python.
-- 4	Count how many students are enrolled in each course.
-- 5	Display students enrolled in more than two courses.
-- 6	Display the student name, course name and enrollment date.
-- Bonus challenge: Display all courses, including courses that currently have zero students enrolled.


-- 1. Display all students along with the courses they are enrolled in.
CREATE VIEW student_details AS
SELECT 
    student_name,
    course_name
FROM students
JOIN enrollments ON enrollments.student_id = students.student_id
JOIN courses ON courses.course_id = enrollments.course_id;

SELECT * FROM student_details;


-- 2. Display all courses taken by Ahmed
SELECT student_name, course_name FROM student_details WHERE student_name = "Ahmed"; -- I tired using VIEW, something i recently learned!

-- 3. Display all students enrolled in Python.
SELECT
    student_name,
    course_name
FROM studentS
JOIN enrollments ON enrollments.student_id = students.student_id
JOIN courses ON courses.course_id = enrollments.course_id
WHERE course_name = "Python";

-- 4. Count how many students are enrolled in each course.
SELECT
    course_name,
    COUNT(student_name) AS total_students
FROM courses 
JOIN enrollments ON enrollments.course_id = courses.course_id
JOIN students ON students.student_id = enrollments.student_id
GROUP BY course_name;

-- 5. Display students enrolled in more than two courses.
SELECT
    student_name,
    COUNT(course_name) AS total_course
FROM courses 
JOIN enrollments ON enrollments.course_id = courses.course_id
JOIN students ON students.student_id = enrollments.student_id
GROUP BY student_name
HAVING total_course > 2;

-- 6. Display the student name, course name and enrollment date.
SELECT 
    student_name,
    course_name,
    enrollment_date
FROM students
JOIN enrollments ON enrollments.student_id = students.student_id
JOIN courses ON courses.course_id = enrollments.course_id;


-- Bonus challenge: Display all courses, including courses that currently have zero students enrolled.
SELECT
    course_name,
    student_name
FROM courses
LEFT JOIN enrollments ON courses.course_id = enrollments.course_id
LEFT JOIN students ON students.student_id = enrollments.student_id;








