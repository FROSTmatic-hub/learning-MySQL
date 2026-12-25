-- Window frames — Practice Round 1
-- Q1. Running total
-- Write a SQL query that displays:
-- - employee_name
-- - department
-- - sales_amount
-- - running_total
-- Requirements:
-- - Calculate the running total separately for each department.
-- - Process employees in ascending order of sales_amount.
-- - Handle employees with equal sales amounts deterministically.
-- - Use an explicit ROWS window frame.

SELECT
    employee_name,
    department,
    sales_amount,
    SUM(sales_amount) OVER(
        PARTITION BY department ORDER BY sales_amount
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )
    FROM employee_sales;


-- Q2. Remaining sales total
-- Write a query that calculates the remaining sales total for each employee within their department.
-- Requirements:
-- - Partition by department.
-- - Order by sales_amount ascending.
-- - Include the current employee through the last employee.
-- - Use an explicit window frame.

SELECT
    employee_name,
    department,
    SUM(sales_amount) OVER(
        PARTITION BY department ORDER BY sales_amount
        ROWs BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
    )
FROM employee_sales;

-- Q3. Department total
-- Write a query that displays every employee alongside their department's total sales.
-- Requirements:
-- - Every employee must remain visible.
-- - The department total should repeat for every employee in that department.
-- - Use a window function.

SELECT
    employee_name,
    department,
    SUM(sales_amount) OVER(
        PARTITION BY department
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    )
FROM employee_sales;


-- Q4. Understand the frame
-- Consider:
-- SUM(sales_amount) OVER(
--     PARTITION BY department
--     ORDER BY sales_amount ASC, employee_id ASC
--     ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
-- )
-- Explain in your own words:
-- 1. What does CURRENT ROW mean?
-- 2. What does UNBOUNDED FOLLOWING mean?
-- 3. Why is this called a remaining sales total?

-- 1. CURRENT ROW means the current row from the TABLE
-- 2. UNBOUNDED FOLLOWING means the till the last row from the TABLE
-- 3. I dont know how to answer this professor



-- Q5. Predict the output
-- Suppose a department has these employees, ordered by sales ascending:
-- Employee	Sales
-- A	10,000
-- B	20,000
-- C	30,000
-- D	40,000
-- What will the window function below return for each employee?
-- SUM(sales_amount) OVER(
--     ORDER BY sales_amount
--     ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
-- )
-- Give me all four results.

-- First SQL will get the current first row, A and current sum which is 10,000
-- Next SQL will get the next unbounded following row B and add it with 10,000 + 20,000 = 30,000
-- Next SQL will get the next unbounded following row c and add it with 30,000 + 20,000 = 50,000
-- And so on.. till the last row D



