-- 1. Our practice dataset
-- Imagine you're working with a company's employee sales database.

-- Create the following table:
-- CREATE TABLE employee_sales (
--     employee_id INT PRIMARY KEY,
--     employee_name VARCHAR(50),
--     department VARCHAR(50),
--     product VARCHAR(50),
--     sales_amount INT
-- );


-- Insert the following records:
-- INSERT INTO employee_sales VALUES
-- (1, 'Ali', 'IT', 'Laptop', 50000),
-- (2, 'Ahmed', 'IT', 'Monitor', 20000),
-- (3, 'Sara', 'HR', 'Laptop', 30000),
-- (4, 'Fatima', 'HR', 'Keyboard', 10000),
-- (5, 'Omar', 'Sales', 'Laptop', 60000),
-- (6, 'Zaid', 'Sales', 'Monitor', 25000),
-- (7, 'Hassan', 'IT', 'Keyboard', 15000),
-- (8, 'Ayesha', 'HR', 'Monitor', 20000),
-- (9, 'Bilal', 'Sales', 'Keyboard', 15000),
-- (10, 'Usman', 'IT', 'Laptop', 40000);

-- You now have your working dataset.

CREATE TABLE employee_sales (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    product VARCHAR(50),
    sales_amount INT
);

INSERT INTO employee_sales VALUES
(1, 'Ali', 'IT', 'Laptop', 50000),
(2, 'Ahmed', 'IT', 'Monitor', 20000),
(3, 'Sara', 'HR', 'Laptop', 30000),
(4, 'Fatima', 'HR', 'Keyboard', 10000),
(5, 'Omar', 'Sales', 'Laptop', 60000),
(6, 'Zaid', 'Sales', 'Monitor', 25000),
(7, 'Hassan', 'IT', 'Keyboard', 15000),
(8, 'Ayesha', 'HR', 'Monitor', 20000),
(9, 'Bilal', 'Sales', 'Keyboard', 15000),
(10, 'Usman', 'IT', 'Laptop', 40000);

-- 2. Exercise questions
-- Question 1 — VIEW
-- Create a VIEW named it_employees that displays only employees belonging to the IT department.
-- Your VIEW should contain:
-- - employee_id
-- - employee_name
-- - department
-- - sales_amount
-- Your task:
-- 1. Create the VIEW.
-- 2. Retrieve all records from the VIEW.
-- 3. Explain why using a VIEW can be useful in this situation.

-- 1. Creating the VIEW
CREATE VIEW it_employees AS
SELECT 
    employee_id,
    employee_name,
    department,
    sales_amount
FROM employee_sales
GROUP BY employee_id, employee_name, department;

-- 2. Retreiving records from VIEW
SELECT * FROM it_employees;

-- 3. VIEW can be useful here because we do not have to write the same repeated GROUP BY query over and over again. We can use the virtual it_employees table to view and modify our data.ALTER


-- Question 2 — HAVING
-- The company wants to identify departments whose total sales exceed ₹70,000.
-- Your task:
-- Write a query that:
-- - Groups employees by department.
-- - Calculates the total sales of each department.
-- - Displays only departments whose total sales exceed 70,000.
-- Return:
-- - department
-- - total_sales

SELECT 
    department,
    SUM(sales_amount) AS total_sales
FROM employee_sales
GROUP BY department
HAVING total_sales > 70000;


-- Question 3 — WITH ROLLUP
-- The company wants a complete sales summary for every department, including the overall company sales.
-- Your task:
-- Write a query that:
-- - Groups records by department.
-- - Calculates total sales for each department.
-- - Uses WITH ROLLUP to generate the grand total.
-- Return:
-- - department
-- - total_sales
-- Identify which row represents the grand total.

SELECT
    department,
    SUM(sales_amount) AS total_sale
FROM employee_sales
GROUP BY department WITH ROLLUP;
-- The NULL row represents the grand total

-- Question 4 — HAVING + WITH ROLLUP
-- Now let's combine the concepts.
-- Management wants to see departments whose total sales exceed ₹50,000, along with a summary row.
-- Your task:
-- Write a query that:
-- - Groups employees by department.
-- - Calculates total sales.
-- - Uses HAVING to filter departments with sales exceeding 50,000.
-- - Uses WITH ROLLUP.
-- Return:
-- - department
-- - total_sales
-- Think carefully about how filtering and rollup interact.

SELECT 
    department,
    SUM(sales_amount) AS total_sales
FROM employee_sales
GROUP BY department WITH ROLLUP
HAVING total_sales > 50000;


-- Question 5 — VIEW + GROUP BY + HAVING
-- The company wants a reusable report showing departments with an average employee sale greater than ₹25,000.
-- Your task:
-- 1. Create a VIEW named high_performing_departments.
-- 2. Group employees by department.
-- 3. Calculate:
--    - Total employees in each department.
--    - Average sales per employee.
--    - Total sales per department.
-- 4. Display only departments whose average sales exceed ₹25,000.
-- 5. Retrieve all records from the VIEW.

CREATE VIEW high_performance_departments AS
SELECT
    department,
    COUNT(employee_name) AS total_employees,
    AVG(sales_amount) AS avg_sales,
    SUM(sales_amount) AS total_sales
FROM employee_sales
GROUP BY department
HAVING avg_sales > 25000;

SELECT * FROM high_performance_departments;













