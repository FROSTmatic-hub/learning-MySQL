-- Scenario: University & Students
-- A university has multiple students, but each student belongs to only one university.
-- Your task is to design a database that represents this relationship.

-- Your tables must contain:
-- 1. universities
-- - university_id (Primary Key)
-- - university_name
-- - location
-- 2. students
-- - student_id (Primary Key)
-- - student_name
-- - age
-- - university_id (Foreign Key)

-- Part 1 – Create the tables
-- 1. Create a database named university_db.
-- 2. Create the universities table.
-- 3. Create the students table.
-- 4. Establish the one-to-many relationship using a foreign key.

CREATE DATABASE university_db;
USE university_db;


CREATE TABLE universities(
    university_id INT PRIMARY KEY AUTO_INCREMENT,
    university_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE students(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50) NOT NULL,
    age INT,
    university_id INT,
    FOREIGN KEY (university_id) REFERENCES universities(university_id)
);


-- Part 2 – Insert records
-- Insert the following data.

-- Universities
-- university_id	university_name	location
-- 1	Amity University	Noida
-- 2	Aligarh Muslim University	Aligarh
-- 3	Delhi University	Delhi
-- Students
-- student_id	student_name	age	university_id
-- 101	Ahmed	24	1
-- 102	Bilal	23	1
-- 103	Hamza	25	2
-- 104	Omar	22	2
-- 105	Yusuf	24	3
-- 106	Zaid	21	1

INSERT INTO universities(university_name, location)
VALUES ("Amity University", "Noida"),
    ("Aligarh Muslim University", "Aligarh"),
    ("Delhi University", "Delhi");

INSERT INTO students(student_name, age, university_id)
VALUES ("Ahmed", 24, 1),
    ("Bilal", 23, 1),
    ("Hamza", 25, 2),
    ("Omar", 22, 2),
    ("Yusuf", 24, 3),
    ("Zaid", 21, 1);

-- Part 3 – JOIN challenges
-- Write SQL queries to answer these questions:
-- 1. Display all students along with their university names.
-- 2. Display only students who belong to Amity University.
-- 3. Display all universities and their corresponding students.
-- 4. Count how many students belong to each university.
-- 5. Display universities that have more than two students.
-- Bonus challenge: Display all universities, including universities that currently have zero students. (Hint: Think about which JOIN preserves every record from the left table.)

-- 1. Display all students along with their university names.
SELECT 
    student_name,
    university_name
FROM students
JOIN universities ON universities.university_id = students.university_id;

-- 2. Display only students who belong to Amity University.
SELECT 
    student_name,
    university_name
FROM students
JOIN universities ON universities.university_id = students.university_id
WHERE university_name = "Amity University";

-- 3. Display all universities and their corresponding students.
SELECT 
    university_name,
    student_name
FROM universities
JOIN students ON universities.university_id = students.university_id;

-- 4. Count how many students belong to each university.
SELECT 
    university_name,
    COUNT(student_name) AS student_count
FROM universities
JOIN students ON universities.university_id = students.university_id
GROUP BY university_name;

 -- 5. Display universities that have more than two students
SELECT 
    university_name,
    COUNT(student_name) AS student_count
FROM universities
JOIN students ON universities.university_id = students.university_id
GROUP BY university_name
HAVING COUNT(student_name) > 2;

-- Bonus challenge: Display all universities, including universities that currently have zero students. (Hint: Think about which JOIN preserves every record from the left table.)
SELECT
    university_name,
    student_name
FROM universities
LEFT JOIN students ON universities.university_id = students.university_id;
