-- We'll use this table:
-- employees
-- employee_id	employee_name	department	salary
-- 101	Ahmed	IT	60000
-- 102	Sara	HR	35000
-- 103	John	IT	80000
-- 104	Aisha	Finance	50000
-- 105	David	HR	45000
-- 106	Fatima	IT	90000
-- 107	James	Finance	70000
-- 108	Mary	HR	30000
-- 109	Ali	Finance	55000
-- 110	Zoya	IT	75000
-- 111	Peter	HR	40000
-- 112	Hassan	Finance	65000
-- We have 12 employees.

CREATE TABLE employees(
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees (employee_id, employee_name, department, salary)
VALUES
    (101, 'Ahmed', 'IT', 60000),
    (102, 'Sara', 'HR', 35000),
    (103, 'John', 'IT', 80000),
    (104, 'Aisha', 'Finance', 50000),
    (105, 'David', 'HR', 45000),
    (106, 'Fatima', 'IT', 90000),
    (107, 'James', 'Finance', 70000),
    (108, 'Mary', 'HR', 30000),
    (109, 'Ali', 'Finance', 55000),
    (110, 'Zoya', 'IT', 75000),
    (111, 'Peter', 'HR', 40000),
    (112, 'Hassan', 'Finance', 65000);



-- Exercise 1 — Divide employees into quartiles
-- Task: Write an SQL query that divides all employees into four salary groups using NTILE().
-- Requirements:
-- 1. Display employee_name.
-- 2. Display salary.
-- 3. Create a column named salary_quartile.
-- 4. Employees with the lowest salaries should belong to group 1.
-- 5. Employees with the highest salaries should belong to group 4.

SELECT 
    employee_name,
    salary,
NTILE(4) OVER(ORDER BY salary) AS salary_quartile
FROM employees;


-- Exercise 2 — Divide employees into halves
-- Now let's change the requirement.
-- The HR department wants to divide all employees into two salary groups:
-- - Group 1: Lower-paid half.
-- - Group 2: Higher-paid half.
-- Your task:
-- Write an SQL query that:
-- 1. Displays employee_name.
-- 2. Displays salary.
-- 3. Uses NTILE() to divide employees into two groups.
-- 4. Names the generated column salary_group.
-- 5. Ensures the lowest salaries enter Group 1.

SELECT 
    employee_name,
    salary,
    NTILE(2) OVER(ORDER BY salary) AS salary_group
FROM employees;


-- Exercise 3 — Unequal distribution
-- Now let's introduce a situation where the rows cannot be divided equally.
-- Imagine the company hires three additional employees. We now have 15 employees.
-- For this exercise, assume the following additional records:
-- employee_id	employee_name	department	salary
-- 113	Robert	IT	48000
-- 114	Zainab	HR	58000
-- 115	Daniel	Finance	85000
-- Your task:
-- Write a query that:
-- 1. Displays employee_name and salary.
-- 2. Uses NTILE(4).
-- 3. Names the generated column salary_quartile.
-- 4. Arranges employees from lowest to highest salary.

INSERT INTO employees (employee_id, employee_name, department, salary)
VALUES
    (113, 'Robert', 'IT', 48000),
    (114, 'Zainab', 'HR', 58000),
    (115, 'Daniel', 'Finance', 85000);

SELECT 
    employee_name,
    salary,
    NTILE(4) OVER(ORDER BY salary) AS salary_quartile
FROM employees;


-- Exercise 4 — NTILE() with PARTITION BY
-- So far, we've divided employees into salary groups across the entire company.
-- But imagine HR has a different requirement:
-- They want to divide employees into four salary groups separately within each department.
-- Your task
-- Write a query that displays:
-- 1. employee_name
-- 2. department
-- 3. salary
-- 4. A generated column called department_quartile

SELECT
    employee_name,
    department,
    salary,
    NTILE(4) OVER(
        PARTITION BY department ORDER BY salary
    ) AS department_quartile
FROM employees;


-- Exercise 5 — Final Challenge
-- The company wants to analyse employee salaries and generate two different classifications.
-- Requirements:
-- 1. Display employee_name.
-- 2. Display department.
-- 3. Display salary.
-- 4. Create overall_quartile using NTILE(4) across the entire company.
-- 5. Create department_quartile using NTILE(4) separately within each department.
-- 6. Sort the final output by department and salary.
-- Your task: Write a single SQL query that accomplishes all six requirements.

SELECT 
    employee_name,
    department,
    salary,
    NTILE(4) OVER(ORDER BY salary) AS overall_quartile,
    NTILE(4) OVER(
        PARTITION BY department ORDER BY salary
    ) AS department_quartile
FROM employees
ORDER BY department, salary;
