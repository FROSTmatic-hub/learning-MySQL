-- Our dataset
-- We'll use one table throughout these exercises.

-- Table: employee_sales
-- employee_id	employee_name	department	sales_amount
-- 101	Ali	IT	50000
-- 102	Ahmed	IT	30000
-- 103	Hassan	IT	40000
-- 104	Sara	HR	20000
-- 105	Fatima	HR	40000
-- 106	Ayesha	HR	30000
-- 107	Omar	Sales	60000
-- 108	Zaid	Sales	25000
-- 109	Bilal	Sales	25000
-- 110	Usman	IT	40000

CREATE TABLE employee_sales(
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(50),
    department VARCHAR(100),
    sales_amount INT
);

INSERT INTO employee_sales (employee_id, employee_name, department, sales_amount)
VALUES
    (101, 'Ali', 'IT', 50000),
    (102, 'Ahmed', 'IT', 30000),
    (103, 'Hassan', 'IT', 40000),
    (104, 'Sara', 'HR', 20000),
    (105, 'Fatima', 'HR', 40000),
    (106, 'Ayesha', 'HR', 30000),
    (107, 'Omar', 'Sales', 60000),
    (108, 'Zaid', 'Sales', 25000),
    (109, 'Bilal', 'Sales', 25000),
    (110, 'Usman', 'IT', 40000);

-- Question 1 — Company-wide ranking
-- The company wants to see a sales leaderboard.
-- Write a query that displays:
-- - Employee name
-- - Department
-- - Sales amount
-- - Employee's rank based on sales
-- Requirements:
-- - Highest sales should receive rank 1.
-- - Employees with identical sales should receive the same rank.
-- - Ranking should happen across the entire company, not separately by department.

SELECT 
    employee_name,
    department,
    sales_amount,
    RANK() OVER(ORDER BY sales_amount DESC) AS employee_rank
FROM employee_sales;


-- Question 2 — Department-wise ranking
-- Now the company wants separate leaderboards for each department.
-- Write a query that displays:
-- - Employee name
-- - Department
-- - Sales amount
-- - Department-wise rank
-- Requirements:
-- - Every department must have its own ranking.
-- - Highest sales within each department should receive rank 1.
-- - Identical sales should receive the same rank.

SELECT
    employee_name,
    department,
    sales_amount,
    RANK() OVER(PARTITION BY department ORDER BY sales_amount DESC) AS department_rank
FROM employee_sales;


-- Question 3 — Understanding DENSE_RANK()
-- The HR department wants to rank employees based on their sales performance, but they don't want ranking positions to be skipped when employees have identical sales.
-- Write a query that displays:
-- - Employee name
-- - Department
-- - Sales amount
-- - Department-wise dense rank
-- Requirements:
-- - Ranking must be calculated separately for each department.
-- - Highest sales should receive rank 1.
-- - Tied employees should share the same rank.
-- - Subsequent ranks must not be skipped.

SELECT
    employee_name,
    department,
    sales_amount,
    DENSE_RANK() OVER(PARTITION BY department ORDER BY sales_amount DESC) department_ranks
FROM employee_sales;

-- Question 4 — ROW_NUMBER()
-- The company wants to assign a unique sequential number to every employee within their department.
-- Write a query that displays:
-- - Employee name
-- - Department
-- - Sales amount
-- - Sequential row number
-- Requirements:
-- - Each department should have its own numbering sequence.
-- - Employees with higher sales should appear first.
-- - Every employee must receive a unique number, even if two employees have identical sales.
-- - Use employee_id as a secondary sorting criterion to break ties.

SELECT 
    employee_name,
    department,
    sales_amount,
    ROW_NUMBER() OVER(PARTITION BY department ORDER BY sales_amount DESC) AS row_num
FROM employee_sales
ORDER BY employee_id;

-- Question 5 — Running sales total
-- The company wants to monitor cumulative sales within each department.
-- Write a query that displays:
-- - Employee name
-- - Department
-- - Sales amount
-- - Running department sales total
-- Requirements:
-- - Calculate the running total separately for each department.
-- - Process employees from lowest sales to highest sales.
-- - Preserve every employee's original record.
-- - Make sure tied sales are handled predictably.
SELECT
    employee_name,
    department,
    sales_amount,
    SUM(sales_amount) OVER(PARTITION BY department ORDER BY sales_amount) AS cumulative_sales
FROM employee_sales;

