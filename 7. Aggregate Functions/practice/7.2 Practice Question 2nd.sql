-- Practice: course_results
-- Create a table named course_results with:
-- - result_id: integer, primary key, auto-increment
-- - student_name: varchar, required
-- - subject: varchar, required
-- - score: integer, required
-- Insert at least 10 rows. Include multiple students per subject and multiple subjects per student.

-- Write queries to:
-- 1. Count all result rows.
-- 2. Find the lowest and highest score.
-- 3. Calculate the average score across all rows.
-- 4. For each subject, show the number of results.
-- 5. For each subject, show the average score.
-- 6. For each student, show their highest score.
-- 7. For each student, show the total of their scores.

CREATE TABLE course_results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    subject VARCHAR(100) NOT NULL,
    score INT NOT NULL
);

INSERT INTO course_results (student_name, subject, score) VALUES
('Alice Johnson', 'Mathematics', 92),
('Alice Johnson', 'Physics', 88),
('Alice Johnson', 'Computer Science', 95),
('Bob Smith', 'Mathematics', 78),
('Bob Smith', 'Physics', 82),
('Bob Smith', 'Chemistry', 74),
('Charlie Brown', 'Mathematics', 85),
('Charlie Brown', 'Computer Science', 91),
('Charlie Brown', 'Chemistry', 79),
('Diana Prince', 'Physics', 94),
('Diana Prince', 'Computer Science', 89),
('Diana Prince', 'Chemistry', 96);

-- 1. Count all result rows.
SELECT COUNT(*) FROM course_results;

-- 2. Find the lowest and highest score.
SELECT MIN(score) AS 'Minimum Score', MAX(score) AS 'Maximum Score' FROM course_results;

-- 3. Calculate the average score across all rows.
SELECT AVG(score) AS 'Average of All Scores' FROM course_results;

-- 4. For each subject, show the number of results.
SELECT subject, COUNT(score) FROM course_results
GROUP BY subject;

-- 5. For each subject, show the average score.
SELECT subject, AVG(score)
FROM course_results
GROUP BY subject;

-- 6. For each student, show their highest score.
SELECT student_name, MAX(score) 
FROM course_results
GROUP BY student_name;

-- 7. For each student, show the total of their scores.
SELECT student_name, SUM(score)
FROM course_results
GROUP BY student_name;