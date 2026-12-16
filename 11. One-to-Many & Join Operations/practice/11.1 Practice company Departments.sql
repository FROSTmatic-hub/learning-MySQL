-- Practice: company departments
-- Create a database named company with two tables:
-- - departments: department_id (primary key, auto-increment), department_name (required)
-- - employees: employee_id (primary key, auto-increment), employee_name (required), salary (decimal), department_id (foreign key to departments)
-- Set the foreign key to delete an associated department’s employees automatically when that department is deleted. Add at least four departments and eight employees. Leave one department with no employees.

-- Then write queries to:
-- 1. Show each employee’s name and department using an INNER JOIN.
-- 2. For each department that has employees, show its name, employee count, and average salary using INNER JOIN and GROUP BY.
-- 3. Show every department and its total salary using LEFT JOIN and GROUP BY. Use IFNULL so the department with no employees shows a total of 0.
-- 4. Get the same all-departments summary using a RIGHT JOIN.
-- 5. Find departments that have no employees.
-- 6. Delete a department that has employees, then display the employees to confirm the cascade.

CREATE DATABASE company;
USE company;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    salary DECIMAL(8,2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
    ON DELETE CASCADE
);


INSERT INTO departments (department_name) VALUES
  ('Engineering'),
  ('Human Resources'),
  ('Sales & Marketing'),
  ('Legal & Compliance');


INSERT INTO employees (employee_name, salary, department_id) VALUES
  ('Aarav Sharma', 85000.00, 1),
  ('Priya Nair', 92500.50, 1),
  ('Rohan Verma', 78000.00, 1),
  ('Ananya Iyer', 61000.75, 2),
  ('Vikram Singh', 58500.00, 2),
  ('Meera Krishnan', 74000.25, 3),
  ('Kabir Patel', 69500.00, 3),
  ('Neha Gupta', 81250.50, 3);


-- 1. Show each employee’s name and department using an INNER JOIN.
SELECT employees.employee_name, departments.department_name FROM employees
JOIN departments ON employees.department_id = departments.department_id;

-- 2. For each department that has employees, show its name, employee count, and average salary using INNER JOIN and GROUP BY.
SELECT 
    employee_name,
    department_name,
    COUNT(employee_id),
    AVG(salary)
FROM departments
LEFT JOIN employees
    ON employees.department_id = departments.department_id
GROUP BY employee_name, department_name;

-- 3. Show every department and its total salary using LEFT JOIN and GROUP BY. Use IFNULL so the department with no employees shows a total of 0.
SELECT 
    department_name,
    IFNULL(SUM(salary), 0) AS "Average Salary"
FROM departments
LEFT JOIN employees
    ON employees.department_id = departments.department_id
GROUP BY department_name;

-- 4. Get the same all-departments summary using a RIGHT JOIN.
SELECT * FROM departments
RIGHT JOIN employees ON employees.department_id = departments.department_id;

-- 5. Find departments that have no employees.
SELECT 
    employee_name,
    department_name
FROM departments
LEFT JOIN employees
    ON employees.department_id = departments.department_id
WHERE employee_name IS NULL;


-- 6. Delete a department that has employees, then display the employees to confirm the cascade.
DELETE FROM departments WHERE department_name = 'Engineering';
SELECT * FROM employees;